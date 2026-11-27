# 06 — Host API (`horizon-mod-vocab/src/host`)

49 файлов `.rs` (~1 197 объявленных методов в ~120 трейтах) + корневой `src/host.rs` (7 строк). Это **только декларации**: реализации и union’ы генерируются.

## Generator

- `src/host.rs:1-7`: `Host`, `ServerHost`, `ClientHost` и скрытые бэкенды — union’ы area-трейтов; «новая область = новый файл, без правки списков». `:7` подключает `include!(OUT_DIR/mod_api_host_areas.rs)`.
- `generated/mod_api_host_areas.rs` (34 934 байта):
  - `:1-49` — `#[path = ".../src/host/<area>.rs"] pub mod <area>;` (все 49 областей);
  - `:50-101` — `pub mod prelude { pub use super::<area>::*; }` — `use mod_api::prelude::*` даёт доступ ко всем area-трейтам;
  - `:104-346` — скрытые макросы `__mod_api_skip_<area>!` для `except(...)`;
  - `:347-489` — макросы реализаций по умолчанию: `impl_host_areas!` (21 трейт), `impl_server_host_areas!` (21), `impl_client_host_areas!` (22), `impl_backend_areas!` (24), `impl_backend_mut_areas!` (18), `impl_client_backend_mut_areas!` (4). Union-трейт они **не** реализуют — это делает вызывающий.
- Каждый метод обязан иметь `#[access(LoadAccess::…)]`. Распределение: WorldOnly 942, Metadata 80, ClientSetup 74, PublishedResources 21.
- Служебные атрибуты: `#[static_call]` (`config.rs:49,56`, `levels.rs:12`), `#[service]` (`services.rs`, `tags.rs:10`), `#[game_method(name)]` (`export.rs:13,21`), `#[raw_text]` (`text.rs:31`), `#[default_on_unavailable]` (`screens.rs:98`). Макро `host_area` (`macros/src/lib.rs:265-330`) определяет родительский union по суффиксу имени трейта и подставляет default-тело `unprovided(label, operation, LoadAccess)`.

## Union-трейты

Определения в `generated/mod_api_generated_host.rs`:

| Трейт | Строка | Состав |
|---|---:|---|
| `Host` | 8 | 21 area: block_entities, block_states, client_view, config, entities, fluids, item_entities, items, keys, levels, living, math, mobs, mod_state, payload_tokens, players, recipe_properties, recipes, resources, tags, text |
| `ServerHost: Host + …` | 13 | advancements, block_entities, block_states, boss_bars, config, displays, entities, items, menus, merchants, minecarts, mobs, mod_enchantments, mod_slots, mod_state, network, players, projectiles, services, world_edit |
| `ClientHost: Host + …` | 17 | client_input, client_narrator, client_options, client_render, client_text, client_view, config, draw, effects, export, item_particles, items, menus, network, payloads, players, recipes, replay, screens, services, world_request |
| `Backend` | 34 | 24 read-area, включая `EffectsClientBackend`, `LivingClientBackend`, `MenusClientBackend`, `PlayersClientBackend` |
| `BackendMut` | 35 | 18 write-area сервера |
| `ClientBackendMut` | 36 | entities, levels, menus, players (client) |

Дополнительно: `Host::backend() -> Option<BackendRef>` (`:9-10`), `capability_providers()` (`:10`), `ServerHost::backend_mut()` (`:14`), `ClientHost::client_backend_mut()` (`:18`).

**Контракт реализаций по умолчанию** (`:4-7`): нереализованный метод паникует с именем метода; игра реализует все; аксессоры бэкендов по умолчанию `None`.

Контексты (`:20-33`):

```rust
pub enum HostSide<'a>   { Server(&'a mut dyn ServerHost), Client(&'a mut dyn ClientHost) }
pub enum LevelSide<'a>  { Server(&'a dyn LevelHost),      Client(&'a dyn LevelHost) }
```

Оба `// no wire: borrows the active host` — заимствование, не данные.

Иерархия уровня (в `world/types.rs`, не в `host/`): `LevelHost` (`:1329`, read: block_state, fluid_state, brightness, is_loaded, tags) → `LevelRandomHost` (`:1430`) → `LevelTicksHost` (`:1448`) → `LevelWriteHost` (`:1486`, set_block, remove_block, play_sound, send_particles). Compile_fail-доки (`:1310-1328`) запрещают использовать `LevelHost` как `Host` и писать через `LevelSide::Client`.

## Хендлы

Все `Copy + Eq + Hash`, приватные поля, `#[wire(internal_field_layouts)]`.

| Хендл | Представление |
|---|---|
| `EntityRef` | `{epoch: WorldEpoch, id: u32}` (`entity/types.rs:141-148`); id уникален в epoch открытого мира; при смене измерения моб пересоздаётся (старый stale), vehicle игрока сохраняет id |
| `LivingRef`, `ItemEntityRef`, `DisplayRef`, `ProjectileRef`, `FishingHookRef`, `MerchantRef`, `MinecartRef`, `MobRef`, `DragonRef` | newtype над `EntityRef` |
| `PlayerRef` | `{entity: EntityRef, uuid: u128}` — идентичность переживает respawn (`entity/types.rs:1077-1099`) |
| `OriginalPlayerRef` | `{token: u64}` — только на время clone-хука |
| `LevelRef` | `{epoch, dimension: DimensionKey, generation: u32}` (`world/types.rs:293-305`) |
| `ChunkRef` | `{level: LevelRef, pos: [i32;2]}` — переживает unload (`world/types.rs:440-449`) |
| `RaidRef` | `{level: LevelRef, id: i32}` |
| `BlockEntityRef` | `{level, position:[i32;3], generation:u64}`; `BlockEntityError::Stale` |
| `BossBarRef` | `{epoch, uuid:u128}` |
| `MenuRef` | `{player: PlayerRef, window: i32, generation: u64}` |

Хендлы резолвятся заново на каждый вызов — это **не указатели**. Чтение принимает `&dyn Host`, запись `&mut dyn ServerHost` / `&mut dyn ClientHost`.

Маршрутизация через `src/backend.rs`: `BackendRef<'a>`, `BackendMutRef<'a>`, `ClientBackendMutRef<'a>` — непрозрачные обёртки; `backend_of/backend_mut_of/client_backend_mut_of` (`:159-161,234-242`). При отсутствии бэкенда: `Option → None`, `bool → false`, `Result<_,E:NoBackend> → E::no_backend()`.

Сгенерированные inherent-методы (`generated/mod_api_generated_host.rs`): `LevelRef` 144, `PlayerRef` 125, `EntityRef` 119, `LivingRef` 71, `MobRef` 53, `DisplayRef` 47, `BossBarRef` 23, `MinecartRef` 23, `BlockEntityRef` 17, `RaidRef` 16, `MenuRef` 14, `MerchantRef` 13, `ItemEntityRef` 11, `ProjectileRef` 11, `ChunkRef` 9, `OriginalPlayerRef` 8, `UnspawnedMobRef` 7, `DragonRef` 4, `FishingHookRef` 3, `SoundRef` 3, плюс по 1 методу у ключей реестров и `WaterTicket`.

## Каталог area (49 файлов)

### Общие (Host/Client/Server)

| Файл | Ключевое |
|---|---|
| `block_entities.rs` | `block_entity`, identity, sync; чтение kind/position/level/data/lock/name/viewers; запись set_lock, merge_data (откатывается при abort), replace_data, set_changed (**не** откатывается!), set_name, data slots |
| `block_states.rs` | lit_block_name, fluid_key, block_state_id/string/default, block_item/item_block, crafting_remainder; 23 backend-метаданных |
| `client_view.rs` | hud_mode, camera_type, is_paused, clock, raycast, view_hit, camera, project, local_item_use, camera_entity, targeting, set_local_rotation |
| `config.rs` | dist, game_version, horizon_version, setting/config_files, instance_dir; server: tick_stats, view/sim distance, set_tick_rate, game_rules, reload_resources; client: translate, setting_bool/choice/f64/color |
| `entities.rs` (1087) | entity, entity_residency, summon, entity_by_uuid, experience_orbs; ~60 read + ~50 write backend-методов (teleport, merge_nbt, run_command, discard, spawn_at_location) |
| `fluids.rs` | cauldron_content_for_block/fluid, cauldron_level |
| `item_entities.rs` | stack, pickup_delay, age, target, owner; set_stack, set_never_pickup |
| `items.rs` (492) | max_stack_size/damage, item_key, default_component, burn_time, compost_chance, item_from_snbt; server dispense/scratch; client give/hover_name/enchantments; container/bundle reads and writes |
| `keys.rs` | biome/game_event/block/effect keys, registry_entry(-in-tag/-key-slot), all `*_keys`, registry_protocol_id |
| `levels.rs` (1615) | is_loaded, chunk; ~125 чтений (biome, structure, block entities, datapack registry, height/light/border, redstone, seed/difficulty/weather, raid, ray trace) и ~78 записей (chunk_set_forced, spawn_mob, set_block, game_rule, explode, strike_lightning, roll_loot, bone_meal) |
| `living.rs` (696) | effects/health/attributes/equipment/pose; записи effects, health, attribute modifiers, equipment, swing, riptide |
| `math.rs` | math_profile — выбор 7 Java Math операций на процесс |
| `mobs.rs` (535) | kill_mob, dragon, goals, navigation, brain, unspawned mob; записи add_goal, move_to, set_brain_target |
| `mod_state.rs` | attachment_query, attachments; server: validate_write, transaction_open/close/lifecycle/current/depth, schedule_task/cancel_task |
| `payload_tokens.rs` | check_payload_token |
| `players.rs` (1406) | fake_player, server_player_inventory, terrain view, profiles; ~75 read + ~80 write (tell, open_mod_menu, scoped action, give_stack, set_inventory_slot) |
| `recipe_properties.rs` | mod_recipe_property_contains (PublishedResources, без аллокаций) |
| `recipes.rs` | recipes_of_type, ingredient, result, known_recipes, book_category; client panel/transfer; backend ingredient test |
| `resources.rs` | resource(pack_type, identifier) — winning bytes из resource stack |
| `tags.rs` | tags() `#[service]`, unresolved_fluid_id, block/fluid in tag, sounds |
| `text.rs` | text_from_json, text_from_legacy, text_to_nbt `#[raw_text]` |

### Только сервер

`advancements`, `boss_bars`, `displays`, `menus` (open/close/set_items + client-side click), `merchants`, `minecarts`, `mod_enchantments`, `mod_slots` (will_change/changed), `network`, `projectiles`, `services`, `world_edit` (bulk: 65 536 columns / 1 048 576 blocks).

### Только клиент

`client_input` (claim_items, poll, cursor, mod_key, consume_click, mappings, clipboard), `client_narrator`, `client_options`, `client_render` (instance groups, refresh visibility/biome colors, sprites), `client_text` (string/visual order/width/split), `draw` (DrawContext, BlockEntityDrawContext, CameraDrawContext, WorldDrawContext), `effects` (sound/particles/fireworks/audio devices), `export` (status/start/stop), `item_particles`, `payloads`, `replay` (state/open/close/pause/speed/seek), `screens` (screen pos/data, blur, mod screens, screenshot), `world_request` (только native).

### Чисто backend

`data_maps`, `fluids_energy` (energy/fluid tank read+write, level pickup/place fluid), `raids`.

## Сервисы (`services.rs`)

**`ServicesServerHost`**: `commands()` → Commands (refresh_commands, feedback, run_command, run_command_with_output — лимит 256 строк × 4096 байт); `levels()` → Levels (list_levels); `messages()` (text_allowed, broadcast); `players()` (server_players, player_by_name, acting_player); `profiles()` (async Mojang resolver, 60 запросов/минуту); `runtime_levels()` (open/unload/delete/is_open/reset_vanilla, кап 64, до конца тика).
**`ServicesClientHost`**: `instance_groups()` (до 16 384 copies/group, 65 536 на мод); `client_session()` (client_server/language/latency/tab_list/frame_stats); `render_assets()` (model/render_pipeline/animation).

Сервисы помечены `#[service]` и в основном **недоступны в WASM**.

## Тестирование

Тестов внутри `src/host/` нет. `FakeHost` (`src/testing.rs:190-192`) реализует `Host` (`:300`), `ServerHost`, `ClientHost`, `Backend`, `BackendMut` и area-трейты через макросы с `except(...)` (`:378-449`). Нереализованный метод паникует с именем. `hooks_tests.rs` содержит compile-only проверки: `client_heights_take_a_client_host` (`:682`), `world_data_and_tick_queries_take_their_hosts` (`:718`), `entity_travel_takes_a_server_host` (`:791`) и др. Настоящие runtime-тесты: `phase.rs:1017-1044`, `server_reload_tests.rs`, `client/client_reload_tests.rs`, `handle_level_tests.rs`.
