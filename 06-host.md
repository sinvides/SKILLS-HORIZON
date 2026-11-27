# 06 — Host API (`horizon-mod-vocab/src/host`)

49 `.rs` files (~1 197 declared methods in ~120 traits) + the root `src/host.rs` (7 lines). These are **declarations only**: implementations and unions are generated.

## Generator

- `src/host.rs:1-7`: `Host`, `ServerHost`, `ClientHost` and hidden backends — unions of area traits; "new area = new file, no list edits". `:7` includes `include!(OUT_DIR/mod_api_host_areas.rs)`.
- `generated/mod_api_host_areas.rs` (34 934 bytes):
  - `:1-49` — `#[path = ".../src/host/<area>.rs"] pub mod <area>;` (all 49 areas);
  - `:50-101` — `pub mod prelude { pub use super::<area>::*; }` — `use mod_api::prelude::*` gives access to all area traits;
  - `:104-346` — hidden macros `__mod_api_skip_<area>!` for `except(...)`;
  - `:347-489` — default implementation macros: `impl_host_areas!` (21 traits), `impl_server_host_areas!` (21), `impl_client_host_areas!` (22), `impl_backend_areas!` (24), `impl_backend_mut_areas!` (18), `impl_client_backend_mut_areas!` (4). They do **not** implement the union trait — the caller does that.
- Every method must have `#[access(LoadAccess::…)]`. Distribution: WorldOnly 942, Metadata 80, ClientSetup 74, PublishedResources 21.
- Auxiliary attributes: `#[static_call]` (`config.rs:49,56`, `levels.rs:12`), `#[service]` (`services.rs`, `tags.rs:10`), `#[game_method(name)]` (`export.rs:13,21`), `#[raw_text]` (`text.rs:31`), `#[default_on_unavailable]` (`screens.rs:98`). The `host_area` macro (`macros/src/lib.rs:265-330`) determines the parent union from the trait name suffix and substitutes the default body `unprovided(label, operation, LoadAccess)`.

## Union traits

Definitions in `generated/mod_api_generated_host.rs`:

| Trait | Line | Composition |
|---|---:|---|
| `Host` | 8 | 21 areas: block_entities, block_states, client_view, config, entities, fluids, item_entities, items, keys, levels, living, math, mobs, mod_state, payload_tokens, players, recipe_properties, recipes, resources, tags, text |
| `ServerHost: Host + …` | 13 | advancements, block_entities, block_states, boss_bars, config, displays, entities, items, menus, merchants, minecarts, mobs, mod_enchantments, mod_slots, mod_state, network, players, projectiles, services, world_edit |
| `ClientHost: Host + …` | 17 | client_input, client_narrator, client_options, client_render, client_text, client_view, config, draw, effects, export, item_particles, items, menus, network, payloads, players, recipes, replay, screens, services, world_request |
| `Backend` | 34 | 24 read areas, including `EffectsClientBackend`, `LivingClientBackend`, `MenusClientBackend`, `PlayersClientBackend` |
| `BackendMut` | 35 | 18 server write areas |
| `ClientBackendMut` | 36 | entities, levels, menus, players (client) |

Additionally: `Host::backend() -> Option<BackendRef>` (`:9-10`), `capability_providers()` (`:10`), `ServerHost::backend_mut()` (`:14`), `ClientHost::client_backend_mut()` (`:18`).

**Default implementation contract** (`:4-7`): an unimplemented method panics with the method name; the game implements all of them; backend accessors default to `None`.

Contexts (`:20-33`):

```rust
pub enum HostSide<'a>   { Server(&'a mut dyn ServerHost), Client(&'a mut dyn ClientHost) }
pub enum LevelSide<'a>  { Server(&'a dyn LevelHost),      Client(&'a dyn LevelHost) }
```

Both are `// no wire: borrows the active host` — a borrow, not data.

The level hierarchy (in `world/types.rs`, not in `host/`): `LevelHost` (`:1329`, read: block_state, fluid_state, brightness, is_loaded, tags) → `LevelRandomHost` (`:1430`) → `LevelTicksHost` (`:1448`) → `LevelWriteHost` (`:1486`, set_block, remove_block, play_sound, send_particles). Compile-fail docs (`:1310-1328`) forbid using `LevelHost` as `Host` and writing through `LevelSide::Client`.

## Handles

All are `Copy + Eq + Hash` with private fields and `#[wire(internal_field_layouts)]`.

| Handle | Representation |
|---|---|
| `EntityRef` | `{epoch: WorldEpoch, id: u32}` (`entity/types.rs:141-148`); the id is unique within an open world epoch; when the dimension changes the mob is recreated (the old one becomes stale), while the player's vehicle keeps its id |
| `LivingRef`, `ItemEntityRef`, `DisplayRef`, `ProjectileRef`, `FishingHookRef`, `MerchantRef`, `MinecartRef`, `MobRef`, `DragonRef` | newtype over `EntityRef` |
| `PlayerRef` | `{entity: EntityRef, uuid: u128}` — identity survives respawn (`entity/types.rs:1077-1099`) |
| `OriginalPlayerRef` | `{token: u64}` — only for the duration of the clone hook |
| `LevelRef` | `{epoch, dimension: DimensionKey, generation: u32}` (`world/types.rs:293-305`) |
| `ChunkRef` | `{level: LevelRef, pos: [i32;2]}` — survives unload (`world/types.rs:440-449`) |
| `RaidRef` | `{level: LevelRef, id: i32}` |
| `BlockEntityRef` | `{level, position:[i32;3], generation:u64}`; `BlockEntityError::Stale` |
| `BossBarRef` | `{epoch, uuid:u128}` |
| `MenuRef` | `{player: PlayerRef, window: i32, generation: u64}` |

Handles are resolved anew on every call — they are **not pointers**. Reads take `&dyn Host`, writes take `&mut dyn ServerHost` / `&mut dyn ClientHost`.

Routing through `src/backend.rs`: `BackendRef<'a>`, `BackendMutRef<'a>`, `ClientBackendMutRef<'a>` — opaque wrappers; `backend_of/backend_mut_of/client_backend_mut_of` (`:159-161,234-242`). When a backend is absent: `Option → None`, `bool → false`, `Result<_,E:NoBackend> → E::no_backend()`.

Generated inherent methods (`generated/mod_api_generated_host.rs`): `LevelRef` 144, `PlayerRef` 125, `EntityRef` 119, `LivingRef` 71, `MobRef` 53, `DisplayRef` 47, `BossBarRef` 23, `MinecartRef` 23, `BlockEntityRef` 17, `RaidRef` 16, `MenuRef` 14, `MerchantRef` 13, `ItemEntityRef` 11, `ProjectileRef` 11, `ChunkRef` 9, `OriginalPlayerRef` 8, `UnspawnedMobRef` 7, `DragonRef` 4, `FishingHookRef` 3, `SoundRef` 3, plus one method each on registry keys and `WaterTicket`.

## Area catalog (49 files)

### Common (Host/Client/Server)

| File | Key points |
|---|---|
| `block_entities.rs` | `block_entity`, identity, sync; reading kind/position/level/data/lock/name/viewers; writing set_lock, merge_data (rolls back on abort), replace_data, set_changed (**not** rolled back!), set_name, data slots |
| `block_states.rs` | lit_block_name, fluid_key, block_state_id/string/default, block_item/item_block, crafting_remainder; 23 backend metadata entries |
| `client_view.rs` | hud_mode, camera_type, is_paused, clock, raycast, view_hit, camera, project, local_item_use, camera_entity, targeting, set_local_rotation |
| `config.rs` | dist, game_version, horizon_version, setting/config_files, instance_dir; server: tick_stats, view/sim distance, set_tick_rate, game_rules, reload_resources; client: translate, setting_bool/choice/f64/color |
| `entities.rs` (1087) | entity, entity_residency, summon, entity_by_uuid, experience_orbs; ~60 read + ~50 write backend methods (teleport, merge_nbt, run_command, discard, spawn_at_location) |
| `fluids.rs` | cauldron_content_for_block/fluid, cauldron_level |
| `item_entities.rs` | stack, pickup_delay, age, target, owner; set_stack, set_never_pickup |
| `items.rs` (492) | max_stack_size/damage, item_key, default_component, burn_time, compost_chance, item_from_snbt; server dispense/scratch; client give/hover_name/enchantments; container/bundle reads and writes |
| `keys.rs` | biome/game_event/block/effect keys, registry_entry(-in-tag/-key-slot), all `*_keys`, registry_protocol_id |
| `levels.rs` (1615) | is_loaded, chunk; ~125 reads (biome, structure, block entities, datapack registry, height/light/border, redstone, seed/difficulty/weather, raid, ray trace) and ~78 writes (chunk_set_forced, spawn_mob, set_block, game_rule, explode, strike_lightning, roll_loot, bone_meal) |
| `living.rs` (696) | effects/health/attributes/equipment/pose; writes: effects, health, attribute modifiers, equipment, swing, riptide |
| `math.rs` | math_profile — selection of 7 Java Math operations per process |
| `mobs.rs` (535) | kill_mob, dragon, goals, navigation, brain, unspawned mob; writes: add_goal, move_to, set_brain_target |
| `mod_state.rs` | attachment_query, attachments; server: validate_write, transaction_open/close/lifecycle/current/depth, schedule_task/cancel_task |
| `payload_tokens.rs` | check_payload_token |
| `players.rs` (1406) | fake_player, server_player_inventory, terrain view, profiles; ~75 read + ~80 write (tell, open_mod_menu, scoped action, give_stack, set_inventory_slot) |
| `recipe_properties.rs` | mod_recipe_property_contains (PublishedResources, allocation-free) |
| `recipes.rs` | recipes_of_type, ingredient, result, known_recipes, book_category; client panel/transfer; backend ingredient test |
| `resources.rs` | resource(pack_type, identifier) — winning bytes from the resource stack |
| `tags.rs` | tags() `#[service]`, unresolved_fluid_id, block/fluid in tag, sounds |
| `text.rs` | text_from_json, text_from_legacy, text_to_nbt `#[raw_text]` |

### Server only

`advancements`, `boss_bars`, `displays`, `menus` (open/close/set_items + client-side click), `merchants`, `minecarts`, `mod_enchantments`, `mod_slots` (will_change/changed), `network`, `projectiles`, `services`, `world_edit` (bulk: 65 536 columns / 1 048 576 blocks).

### Client only

`client_input` (claim_items, poll, cursor, mod_key, consume_click, mappings, clipboard), `client_narrator`, `client_options`, `client_render` (instance groups, refresh visibility/biome colors, sprites), `client_text` (string/visual order/width/split), `draw` (DrawContext, BlockEntityDrawContext, CameraDrawContext, WorldDrawContext), `effects` (sound/particles/fireworks/audio devices), `export` (status/start/stop), `item_particles`, `payloads`, `replay` (state/open/close/pause/speed/seek), `screens` (screen pos/data, blur, mod screens, screenshot), `world_request` (native only).

### Backend only

`data_maps`, `fluids_energy` (energy/fluid tank read+write, level pickup/place fluid), `raids`.

## Services (`services.rs`)

**`ServicesServerHost`**: `commands()` → Commands (refresh_commands, feedback, run_command, run_command_with_output — limit of 256 lines × 4096 bytes); `levels()` → Levels (list_levels); `messages()` (text_allowed, broadcast); `players()` (server_players, player_by_name, acting_player); `profiles()` (async Mojang resolver, 60 requests/minute); `runtime_levels()` (open/unload/delete/is_open/reset_vanilla, cap of 64, until end of tick).
**`ServicesClientHost`**: `instance_groups()` (up to 16 384 copies/group, 65 536 per mod); `client_session()` (client_server/language/latency/tab_list/frame_stats); `render_assets()` (model/render_pipeline/animation).

Services are marked `#[service]` and are mostly **unavailable in WASM**.

## Testing

There are no tests inside `src/host/`. `FakeHost` (`src/testing.rs:190-192`) implements `Host` (`:300`), `ServerHost`, `ClientHost`, `Backend`, `BackendMut` and the area traits via macros with `except(...)` (`:378-449`). An unimplemented method panics with its name. `hooks_tests.rs` contains compile-only checks: `client_heights_take_a_client_host` (`:682`), `world_data_and_tick_queries_take_their_hosts` (`:718`), `entity_travel_takes_a_server_host` (`:791`) and others. Real runtime tests: `phase.rs:1017-1044`, `server_reload_tests.rs`, `client/client_reload_tests.rs`, `handle_level_tests.rs`.
