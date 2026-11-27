# 02 — API surface catalog (`surface.json`)

This is the main reference. 7 034 387 bytes, `schema: 2`, hash `2569252f537f461ff976bcb1882a82e4`. If you need the exact signature, side, contract, or constraints of a hook/method — look here, not in generated code.

## Top-level sections

| Section | Count | What it contains |
|---|---:|---|
| `hooks` | 775 | Engine extension points |
| `traits` | 224 | Public traits (Host, Backend, area traits, registrars, listeners) |
| `handles` | 1 814 | Handle methods (`LevelRef::…`, `PlayerRef::…`, …); **all `wasm: true`** |
| `functions` | 66 | Free functions (`java_math::*`, `strict_math::*`, `block::fluid_util::*`, `profiling::guard`, payload/transaction helpers) |
| `macros` | 4 | `Wire`, `horizon_mod`, `horizon_part`, `if_installed!` |
| `types` | 1 704 | Public structs/enums with fields and wire information |
| `parts` | 6 | block, block_entity, entity, fluid, item, menu |
| `capabilities` | 12 | ITEMS, FLUIDS, ENERGY, STORAGE, etc. |
| `behaviours` | 2 | `add_to_merging`, `block_entity_templates` |

Unique IDs including all nested elements — **14 969**: `type:` 7 783, `hook:` 3 463, `handle:` 1 814, `method:` 1 584, `trait:` 224, `fn:` 66, `capability:` 12, `part:` 6, `macro:` 4, `behaviour:` 2.

## Record format

- **`hooks[]`**: `id`, `hash`, `doc`, `engine.target` (e.g. `horizon_client::game::native_hooks::…::native_*` or `mod_api::world::ground::native_alter_ground`), `counterparts` (neoforge/paper/bukkit), `version`, `side`, `contract`, `cancellable`, `scope` (`kind` + `key`), `host` (`read`/`level`), `context` (`registration`/`loop`/`worldgen`/`data_load`), `arguments[]`, `output`, `refs[]`, `fields[]`.
- **`traits[]`**: `id`, `hash`, `doc`, `paths`, `role` (`call`/`implement`/`none`), `side`, `bounds`, `methods[]`, `refs`.
- **`handles[]`**: `id`, `hash`, `doc` (starts with `Side: …`), `signature` (e.g. `fn set_transient_forced(self, _: &mut dyn ServerHost, _: TicketController, _: u128, _: bool, _: bool) -> bool`), `wasm`, `refs`.
- **`types[]`**: `id`, `hash`, `doc`, `shape`, `paths`, `impls`, `fields_hash`, `kind` (struct/enum/tuple_struct/alias/unit_struct), `wire`, `wire_form`, `constructible`, `non_exhaustive`, `fields[]`, `refs`.
- **`parts[]`**: `id`, `hash`, `doc`, `trait`, `hooks[]`.
- **`capabilities[]`**: `id`, `hash`, `doc`, `kind`, `constant`, `handler`, `context`, `refs`.
- **`behaviours[]`**: `id`, `hash`, `doc`, `version`, `tests[]`.

Example handle record (`handle:ChunkRef::set_transient_forced`): holds a chunk with a runtime-only ticket for a single operation; it is not saved, does not appear in `mod_forced_chunks` or `validate_tickets`, and ends when the level is closed.

## Hook taxonomy

**Contracts:**

| Contract | Count | Meaning |
|---|---:|---|
| `listen` | 413 | Notification; a mod can read/change the event but does not replace the game's primary result |
| `cancel` | 189 | The action can be cancelled (`cancelled: bool`) |
| `collect` | 115 | A mod appends to the output `Vec`/value (e.g. `updates`, `lines`, `provider`) |
| `replace` | 58 | A mod replaces the response (e.g. `path_type`) |

**Sides:** server 465, client 213, both 97.
**Host access:** 712 without host, `read` 52, `level` 11.
**Context:** 691 without special context, registration 43, loop 31, worldgen 6, data_load 4.
**Scope (scoped hooks, called only for parts):** block 84, item 41, block_entity 20, menu 3, fluid 1, entity 1.
**Versions:** 1 — 705, 2 — 66, 3 — 3, 4 — 1. Cancellable — 155. Marked "new hook" / with an upstream discrepancy — 62.

**Common name prefixes:** `player_*` (103), `block_*` (37), `register_*` (35), `entity_*` (33), `screen_*` (31), `living_*` (31), `client_*` (24), `item_*` (23), `render_*` (18), `can_*` (17), `on_*` (17), `is_*` (13), `mob_*`, `menu_*`, `server_*`, `world_*`, `use_*`, `should_*`, `chunk_*`, `fluid_*`, `camera_*`, `loot_*`, `anvil_*`, `furnace_*`, `vehicle_*`, `rail_*`, `recipe_*`, `enchant_*`, `tooltip_*`, `replay_*`.

**Engine target:** 721 `(hook:)horizon_client::game::native_hooks::…`, 10 `mod_api::…` (e.g. worldgen `native_alter_ground`).

** Counterparts:** mostly NeoForge 26.3. 98 hooks are honestly marked "none (NeoForge has no such event)", 9 — "Horizon-only", 4 are related to Horizon replays. There are Paper/Bukkit analogues (`EntityTameEvent`, `PlayerArmorStandManipulateEvent`, etc.).

**Doc constraints (frequency in documentation):** authoritative server mention — 65, read-only Host — 45, panics/phase — 33, journal/replay — 29, worker thread — 7, game thread — 5, no Host — 2, wasm — 15.

## Changelog mechanism

`sdk.json:surface.changes` — 40 id: 15 `type:`, 8 `method:`, 5 `handle:`, 5 `hook:`, 4 `trait:`, 3 `fn:`. All are present in `surface.json`.

New hooks in this release and their meaning:

| id | Side/contract | Purpose |
|---|---|---|
| `hook:export_ended` | client/listen | Mod-initiated video export finished; number of complete frames, final status |
| `hook:hotbar_attack_indicator_progress` | client/listen | Change the attack indicator progress for a frame; 0..1, 1 hides the fully charged indicator |
| `hook:mod_slot_will_change` | server/cancel | Cancellable moment before writing a stack into a mod equipment slot |
| `hook:mod_slot_changed` | server/listen | Committed notification after the write |
| `hook:registered_player_command` | server/cancel | A player sent a command rooted in the mod command tree; before argument parsing |

New traits: `ClientHost`, `ServerHost`, `prelude::ExportClientHost`, `prelude::ModSlotsServerHost`; new functions: `item::mod_slots::native_mod_slot_changed/will_change`, `profiling::guard`; new handles: `ExportRequest::new`, `PlayerInventoryMove::new`, `PlayerInventorySnapshot::new`, `PlayerRef::send_sidebar`, `ChunkRef::set_transient_forced`.

`surface.notes` — two targeted clarifications: transient chunk tickets and `mod_command_raw`; both with `migrate: "Additive …"` (no action needed).

## Parts, capabilities, behaviours

**6 parts** (trait + a set of scoped hooks):

| id | trait | Hooks (examples) |
|---|---|---|
| `part:block` | `BlockPart` | neighbor_changed, random_tick, tick_block, update_shape, … |
| `part:block_entity` | `BlockEntityPart` | block_entity, block_entity_tick(s), update_tag, … |
| `part:entity` | `EntityPart` | general_entity_tick (goals/behaviors/spawn size — not hooks) |
| `part:fluid` | `FluidPart` | fluid_rules |
| `part:item` | `ItemPart` | tooltip, use_on, use_item, hurt_enemy, … |
| `part:menu` | `MenuPart` | menu_slot_rules, menu_still_valid, menu_transfer |

**12 capabilities:** `ENERGY` (block), `FLUIDS` (block), `ITEMS` (block), `STORAGE` (block, Horizon-specific), `ENTITY_AUTOMATION`, `ENTITY_ENERGY`, `ENTITY_FLUIDS`, `ENTITY_ITEMS`, `ITEM_ENERGY`, `ITEM_FLUIDS`, `ITEM_ITEMS`, plus a manifest capability `registries` (new blocks/items/effects from `data/`, API 0.2). Handlers: `dyn EnergyHandler`, `dyn ResourceHandler<ItemResource|FluidResource>`, `dyn ItemStorage`.

**2 behaviour:** `add_to_merging` (set/pool/processor files with `horizon:add_to`, priority `horizon:priority`, default 1000) and `block_entity_templates` (a mod block without its own block entity type inherits a template class).

**4 macro:**

- `Wire` — derive owned-value encoding for native/WASM; attributes `crate`, `via`, `internal_field_layouts`.
- `horizon_mod` — subscriptions + `hooks()` + WASM export; `#[listener(priority = <i32>, receive_cancelled)]`.
- `horizon_part` — scoped subscriptions for 7 part traits; `#[listener]` is forbidden.
- `if_installed!` — a single guard for an optional dependency in native (`#[cfg(feature)]`) and WASM (feature + `is_loaded`).

## How to query

```powershell
$SDK = "C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk"
$s = Get-Content "$SDK\surface.json" -Raw | ConvertFrom-Json

# All hooks matching "harvest"
$s.hooks | Where-Object { $_.id -match 'harvest|crop' } | Select-Object id,side,contract,doc | Format-List

# PlayerRef method signatures
$s.handles | Where-Object { $_.id -like 'handle:PlayerRef::*' } | Select-Object id,signature

# Type fields
($s.types | Where-Object { $_.id -eq 'type:ExportRequest' }).fields | Format-Table id,type,doc

# ServerHost trait methods
($s.traits | Where-Object { $_.id -eq 'trait:ServerHost' }).bounds
```
