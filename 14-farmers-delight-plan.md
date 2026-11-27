# 14 — Farmer's Delight port plan for Horizon SDK

Project working folder: `C:\Users\novvyim\Documents\farmersdelight`. SDK: `C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk`.

This is a roadmap, not ready-made code. Always verify exact signatures against `surface.json`. See also `10-patterns.md`.

## 0. Port principle

Farmer's Delight is mostly **content + block/item behaviors + custom recipes + block entities**. All of this is covered by:

| FD subsystem | Horizon mechanism |
|---|---|
| Blocks (board, cooking pot, stove, basket, mats, wild plants, crops) | `BlocksRegistrar::{block_key, attach_block_part, attach_block_part_tag}`, `BlockPart` |
| Items (knives, tableware, food, dough, seeds) | `ItemsRegistrar::{item_key, attach_item_part, register_tooltip_appender}`, `ItemPart` |
| Block entities (cooking pot, cutting board, containers) | `BlockEntitiesRegistrar::{declare_block_entity_type, attach_block_entity_part, declare_block_entity_part_state}`, `ModBlockEntity`/`ModContainer` |
| Slots/fluids/energy | capabilities `ITEMS`, `FLUIDS`, `STORAGE`, `ENERGY`; `default_capabilities::{block_container, block_fluids}` |
| Recipes (cutting board, cooking pot) | `register_recipe_type` + `add_recipe_serializer`, `CraftingRecipeKind`, `RecipeRule`, `recipe_book_type`, `menu_recipe_book` |
| Growth/harvesting | scoped hooks `random_tick`, `tick_block`, `harvest`, `use_on`, `can_sustain_plant_v2` |
| State synchronization | `ModRevision`, payload (`add_typed_payload`), attachment storage if needed |
| Client UI/rendering | `draw.rs` (DrawContext/BlockEntityDrawContext), `screens.rs`, item model context, sounds/particles |
| Data/tags/localization | datapack registries, data maps, tags, `behaviour:add_to_merging` |

**No need** for worldgen interfaces (chunk generator/biome source/density function), so the WASM limitations from `11-pitfalls.md` do not get in the way here — the mod can be built both natively and in WASM.

## 1. Skeleton and infrastructure (phase 0)

1. Create a crate with a `mod_api` dependency, `#[horizon_mod] impl Hooks` (template from `api/src/lib.rs:12-30`).
2. Set up tests: `mod_api::testing::with_mods` + `FakeHost` (`api/src/testing.rs:4-12`); TODO tests for each registration call.
3. Fix the `farmersdelight` namespace and verify it against manifest-owned namespaces (`parts/owned_namespaces.rs:4-34`).
4. Check that the build passes with `wasm32` as well (feature `wasm-guest` for transport tests).

**Readiness criterion:** the empty mod loads, register is called, tests are green.

## 2. Basic content (phase 1)

For each group of items/blocks:

```rust
fn register(&self, r: &mut dyn Registrar, cx: &RegistrationContext) {
    let knife = r.item_key("farmersdelight:knife");
    r.attach_item_part(knife, KnifePart);
    let board = r.block_key("farmersdelight:cutting_board");
    r.attach_block_part(board, CuttingBoardPart);
    r.attach_block_part_tag("farmersdelight:cutting_surfaces", CuttingBoardPart);
}
```

- All IDs must be in your own namespace only; duplicate parts of the same `type_name` on one object will be rejected (`parts/unions.rs.in:1-3`).
- For tag bindings, remember: they are resolved **anew** when a world is opened and on `/reload`, and the earlier one by `mod_index` wins (`parts/shared.rs:404-543`).
- Registration is atomic: on `cx.refuse(...)` all of the mod's declarations are rolled back by a checkpoint (`registration_refusal.rs:28-79`).

**Criterion:** all blocks/items are registered, keys resolve, no refusals.

## 3. Block entities and capabilities (phase 2)

1. `declare_block_entity_type(...)`, and if needed `block_entity_type_key` and `set_block_entity_transform` (for structures).
2. `ModBlockEntity` + `ModRevision` (`item/containers.rs:13-52,194-199`); every `DerefMut` advances the revision — a cheap replacement for comparing contents.
3. Slots: either `r.block_container(...)` (the built-in provider) or your own `r.block_capability(&ITEMS, …)` with `before_game` only if you need to intercept the vanilla response. Doc example: `r.block_capability(&ITEMS, &bin, |…| Some(Box::new(Voids)))`.
4. Cooking pot fluids: `r.block_fluids(...)` + the `FLUIDS` capability; or your own `FluidHandler`. Remember: the first responder wins, `before_game → game → others` (`parts/capabilities.rs:122-155`).
5. All mutations go through `run_transaction(host, |tx| …)` (`item/transaction.rs:163-188`); abort on `Err`/panic. `merge_data/replace_data` roll back, `set_changed` does not.

**Criterion:** opening/closing a container, inserting/extracting items and fluids, and correct abort behavior.

## 4. Recipes (phase 3)

Custom FD recipe types (cutting board, cooking pot):

1. `r.register_recipe_type("farmersdelight:cutting")` or `r.add_recipe_serializer(...)` — the latter also requires a Wire codec.
2. Implement `CraftingRecipeKind`: `decode(json)` (without the `type` field), `matches`, `assemble` (counts 1..=99), `remaining_items`, `write` (≤1 MiB).
3. Ingredients: `Ingredient` with `items/order/custom/children/rule/display`; NeoForge forms (`compound`, `intersection`, `difference`, `components`) are supported via `__private/ingredient_parser.rs`.
4. Recipe book: `r.recipe_book_type("farmersdelight:book")` (≤256 bytes, ≤1024 books), link it to the menu with `r.menu_recipe_book(...)`.
5. For "simple" transformations (compost, dyeing), you can get by with the 15 ready-made `RecipeRule`s (`item/recipe_rule.rs:135`).

**Criterion:** the recipe reads from JSON, matches, assembles, leftovers are correct, and the book shows categories.

## 5. Crops and interactions (phase 4)

- `BlockPart` with `random_tick`/`tick_block` for growth; deterministic RNG — `LevelRandomHost::random()`/`set_random()`, not `std::rand`.
- Hooks `can_sustain_plant`, `may_place_on`, `can_survive` (native calls in `world/survival.rs`) — only if vanilla rules need replacing.
- Harvesting: scoped hooks `harvest`, `use_on` (`ItemPart`/`BlockPart`) + `survival` checks; keep the response in the write boundary — `ItemStack` checks write limits, not the record (`item/item_stack.rs:46-58`).
- Wild plants: `GroundProvider` (`world/ground.rs:45`) or ordinary block parts.

**Criterion:** growth is deterministic, harvesting does not break stack boundaries, tag-parts are correctly recomputed on `/reload`.

## 6. Menus, client, synchronization (phase 5)

- `MenuPart` (`menu_slot_rules`, `menu_still_valid`, `menu_transfer`), `MenuSlotPlace` for slots without a block.
- Cooking pot/cutting board progress: `ModRevision` + typed payload (`add_typed_payload`) or an attachment with `sync: true` (`runtime/attachments.rs`, `AttachmentPolicy`). The payload is published **after the root commit**.
- Client: `DrawContext`/`BlockEntityDrawContext` for rendering, `screens.rs` for screens, `register_tooltip_appender` with anchors (23 vanilla ones), sounds/particles locality via `ClientHost` (some queued to the frame).
- Don't forget `client_requirements`: a client part or a mandatory client payload makes the mod not server-only (`parts/client_requirements.rs`).

**Criterion:** the GUI works, state is synchronized, and the client part does not break a server-only installation.

## 7. Data, tags, localization (phase 6)

- Block/item tags: `attach_block_part_tag`/`attach_item_part_tag`; `tags()` is `#[service]` only in an available phase.
- Data maps: `typed_entries!`, latest file wins, `#tag`, replace/remove (`world/data_maps.rs`).
- Datapack registry for custom mod data: flat field schema, atomic loading (`world/datapack_registry*.rs`).
- `behaviour:add_to_merging` lets you add entries to other mods' structure sets/pools/processor lists via `horizon:add_to` (priority by `horizon:priority`, default 1000).

## 8. Verification and quality (phase 7)

- `with_mods` + `FakeHost` tests for every registration and capability.
- `profiling::guard`/`install(provider)` — measure hot paths (cooking pot tick, recipe recycling).
- `update-knowledge.ps1 -CheckOnly` before updating the SDK: check the surface commit/hash drift.
- Verify the WASM build: `cargo build --target wasm32-… --features wasm-guest` (via Horizon launcher tools).

## Risks and how to avoid them

| Risk | Mitigation |
|---|---|
| Registration refusal due to a foreign namespace | `owned_declaration_id`, all IDs prefixed with `farmersdelight:` |
| Two parts of the same kind on a block | one `type_name` per object; tag-parts are deduplicated by `mod_index` |
| Capability intercepted by another mod | choose `before_game` explicitly only where needed; remember first-wins |
| Stale block entity handle | `generation` in `BlockEntityRef`; re-resolve after the block changes |
| Phase violation | write to the world only with `&mut dyn ServerHost` in `World`; RegistrationContext is not a Host |
| Lost synchronization | `ModRevision` + payload after commit; `set_changed` does not roll back |
| Exceeding recipe limits | ≤1 MiB wire value; counts 1..=99 |
| API drift on SDK update | `stats-baseline.json` + `update-knowledge.ps1 -CheckOnly` |
