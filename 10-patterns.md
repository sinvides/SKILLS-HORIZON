# 10 — Practical Recipes

The patterns below are the typical sequence of actions for a modder. Always verify the exact signatures in `$SDK\surface.json`.

## 1. Minimal Mod

```rust
use mod_api::{Hooks, PlayerLoggedInEvent, ServerHost, Text};

#[derive(Default)]
struct Mod;

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn player_logged_in(&self, host: &mut dyn ServerHost, e: &mut PlayerLoggedInEvent<'_>) {
        if let Some(p) = host.player(e.player) {
            let _ = p.tell(host, Text::literal(format!("hello, {}", e.name)));
        }
    }
}
```

Source: `api/src/lib.rs:12-30`, macro `macros/src/lib.rs:332-342`.

## 2. Priority and "receive cancelled"

```rust
#[mod_api::horizon_mod]
impl Hooks for Mod {
    #[listener(priority = 100, receive_cancelled)]
    fn player_chat(&self, host: &mut dyn ServerHost, e: &mut PlayerChatEvent<'_>) { /* … */ }
}
```

`receive_cancelled` only compiles on a cancellable hook; priority is descending, then dependency order.

## 3. Registering an Item/Block and a Part

```rust
#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn mod_api::Registrar, cx: &mod_api::RegistrationContext) {
        let key = r.item_key("my_mod:custom_item");          // ItemsRegistrar
        r.attach_item_part(key, MyItemPart);                 // ItemPart
        let block = r.block_key("my_mod:custom_block");      // BlocksRegistrar
        r.attach_block_part(block, MyBlockPart);
        // refuse registration with the mod name:
        // cx.refuse("invalid id: …");
    }
}

#[mod_api::horizon_part]
impl ItemPart for MyItemPart {
    fn use_on(&self, host: &mut dyn ServerHost, event: &mut UseOnEvent<'_>) { /* … */ }
}
```

Sources: `api/src/parts/items.rs:1890+`, `blocks.rs:18+`, `07-parts.md`.

## 4. Capability (Energy/Fluids/Slots)

```rust
fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.block_capability(&mod_api::ENERGY, &my_handler, |_host, _side, _level, _pos| {
        Some(Box::new(MyEnergyHandler))
    });
    // the default provider is already in the game:
    // r.block_container(block, …);
    // r.block_fluids(block, …);
}
```

Rules: `before_game → game → others`, the first responder wins; `Capability<T>` carries `owner: Option<&'static str>`; `checked()` rejects an answer > asked. `EnergyHandler` only works in a transaction. Sources: `07-parts.md`, `vocab/src/item/capability.rs`, `energy_capability.rs`.

## 5. Recipe and Recipe Book

1. `r.register_recipe_type("my_mod:my_type")` — a read-only type, or `r.add_recipe_serializer(...)` with a Wire codec.
2. Implement `CraftingRecipeKind`: `decode(json)` (without the `type` field), `matches`, `assemble` (counts 1..=99), `remaining_items`, `write` (≤1 MiB wire).
3. `r.recipe_book_type("my_mod:my_book")` (≤256 bytes, ≤1024 books, own namespace only).
4. Link the menu: `r.menu_recipe_book(menu_key, book_decl)` (`api/src/parts/menus.rs:8-60`).

Ingredients: `Ingredient {items, order, custom, children, rule, display}`; NeoForge-compatible JSON is parsed by `__private/ingredient_parser.rs`.

## 6. Payload (Custom Packet)

```rust
#[derive(Wire, PayloadCodec)]
struct MyPayload { value: u32 }

fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.add_typed_payload::<MyPayload>("my_mod:payload", Direction::ToClient, ...);
}
```

Rules: the scheme is a deterministic FNV hash of the fields; the token is bound to the frozen `load` generation; sending verifies the token and fails if the mod is disabled or the load is stale; a panic in the receiving callback disables it forever; a client-bound payload imposes a client requirement on the packet. Sources: `07-parts.md`, `08-world-item-wire.md` (`payload/`).

## 7. Worldgen (Native Only!)

```rust
fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.add_biome_source("my_mod:source", MyBiomeSource);
    r.add_density_function_type("my_mod:df", |json| /* decode */);
    r.add_chunk_generator("my_mod:gen", MyChunkGenerator);
}
```

The traits are pure: `possible_biomes`/`noise_biome` (allocation-free), `DensityFunction::{range,varies_with_y,sample,fill}`, `ChunkGenerator::{build_terrain,vanilla_stages}`. No Host, no writes outside `ChunkAccess`, determinism from the seed. In WASM these three registrations panic.

## 8. Transactions and Moving Resources

```rust
mod_api::run_transaction(host, |tx| {
    let a = from.capability(&ITEMS, ...)?.ok_or(...)?;
    let b = to.capability(&ITEMS, ...)?.ok_or(...)?;
    move_resources(&a, &b, Some(&filter), tx)?;
    Ok(())
});
```

`Ok` → commit, `Err`/panic → abort; nested transactions left open are aborted first. `TransactionSeal` cannot be forged. Source: `vocab/src/item/transaction.rs:163-188`.

## 9. Client Rendering

- `r.register_key_mapping("my_mod:key")` (`api/src/parts/key_mappings.rs:30`).
- Implement a client hook and obtain `&mut dyn ClientHost`; draw via `DrawContext` (`host/draw.rs:26+`): `size`, `quad`, `fill`, `sprite`, `item`, `text`, `gui_nine_slice`, `draw_scene`.
- For 3D: `BlockEntityDrawContext` (PoseStack, `light`, `cube`, `model`, `fluid_box`), `WorldDrawContext` (instance groups, lines, quads).
- For chunk geometry: implement `SectionGeometry` and register it via the `add_section_geometry` hook; limits are 262144 quads / 32 MiB per section.
- For poses: `r.register_arm_pose(...)` + the `get_arm_pose`/`arm_pose_transform` hooks.

## 10. Commands

1. `r.add_command_argument("my_mod:arg", ...)` (`api/src/parts/command_arguments.rs:4`).
2. Listen for `hook:registered_player_command` (new in this release): fires after a command with a root from the mod command tree is entered and the permission check passes, **before argument parsing**; the text has no `/` and is untrusted; return `Flow::Cancel` to handle it yourself.
3. For output: `ServicesServerHost::commands()` → `run_command`, `feedback`.

## 11. One-Operation Chunk Ticket

`handle:ChunkRef::set_transient_forced(host, controller, operation_id, value, natural_spawning)` — holds a chunk with a runtime-only ticket; it is not persisted, not listed in `mod_forced_chunks`, not passed to `validate_tickets`, and ends when the level closes. Ideal for finding a teleport destination.

## 12. Testing a Mod

- Use `mod_api::testing::with_mods(&[…], || { … })` (`api/src/testing.rs:4-12`); `FakeHost` implements Host/ServerHost/ClientHost/Backends.
- An unimplemented `FakeHost` method panics with its name — implement the needed area or use `impl_*_areas!(Type, except(...))`.
- Checking phases: the test double in `load_state.rs:190-209` shows how to check `current_phase()`.
- For wire compatibility, see `vocab/src/wire/wire_layout_tests.rs` (golden bytes) and `depth_tests.rs`.
- Compile-fail checks of host types: `vocab/src/hooks_tests.rs:682-884`.

## 13. Finding the Right API for a Task

```powershell
$SDK = "C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk"
$s = Get-Content "$SDK\surface.json" -Raw | ConvertFrom-Json
# Hooks by keyword
$s.hooks | Where-Object { $_.doc -match 'crop|harvest' } | Select-Object id,side,contract
# All PlayerRef methods
$s.handles | Where-Object { $_.id -like 'handle:PlayerRef::*' } | Select-Object id,signature
# Capability description
$s.capabilities | Where-Object { $_.id -like '*energy*' } | Select-Object id,doc
```
