# 12 — Индекс файлов: путь → назначение

`$SDK = C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk`, `$API = $SDK\api\crates`.

## Корень SDK

| Путь | Назначение |
|---|---|
| `$SDK\sdk.json` | Манифест релиза: commit, игра 26.3, toolchain, package_format, content_api, ассеты/хэши, маршруты сборки, changelog поверхности |
| `$SDK\surface.json` | Каталог API: 775 hooks, 224 traits, 1 814 handles, 66 functions, 4 macros, 1 704 types, 6 parts, 12 capabilities, 2 behaviours |
| `$SDK\api.lock` | Пустой (0 байт) |
| `$SDK\build` | Коммит сборки (40 байт) |
| `$SDK\api\Cargo.toml` | Workspace, 5 members, resolver 2 |
| `$SDK\api\Cargo.lock` | Фиксация версий зависимостей, формат 4 |

## `horizon-core`

| Путь | Назначение |
|---|---|
| `src/lib.rs` | Корень, 36 модулей, реэкспорт LevelKey/VANILLA_VERSION |
| `src/version.rs`, `release.rs` | Константы MC 26.3 и версия Horizon |
| `src/identifier.rs`, `text.rs`, `java_character.rs`, `character_names.rs`, `java_number.rs`, `java_hash_map.rs` | Java-совместимые идентификаторы, числа, символы, HashMap |
| `src/nbt.rs`, `nbt_snbt.rs`, `json_nbt.rs`, `nbt_network_tests.rs` | NBT/SNBT/JSON кодеки и точные сетевые байты |
| `src/jmath.rs`, `jmath/*` | java.lang.Math, fdlibm, platform-specific версии |
| `src/geometry/mod.rs`, `trig.rs`, `shape.rs` (+`join/face/create`), `movement.rs`, `sweep.rs`, `traversal.rs`, `border.rs` | Геометрия, VoxelShape, разрешение движения, обход блоков/луча, границы мира |
| `src/position.rs`, `position/iter.rs`, `bounding_box.rs` | BlockPos/SectionPos/ChunkPos, итерация коробок |
| `src/storage.rs`, `paletted.rs` | PackedStorage, PalettedContainer, бюджет палитр |
| `src/random.rs`, `random/{hash,positional,owner,ordered,worldgen}.rs`, `random/worldgen/oracle_tests.rs` | Два ГПСЧ, positional/owner адаптеры, параллельные lanes, oracle из client.jar |
| `src/noise/{mod,perlin,simplex,normal,stack,volume}.rs` | Шумовые сэмплеры |
| `src/density/{mod,arithmetic,selection,spline,interpolation,interval,rounding,power,slice,surface,cache,end_islands,beardifier,terrain_noise,world_fields}.rs`, `density/graph/*` | Density-граф, компилятор, сэмплеры |
| `src/biome.rs`, `biome/seed_hash.rs` | BiomeZoom, obfuscate_seed |
| `src/ticks/{mod,heap,index,generation}.rs` | Планировщик тиков, куча JDK, deadline index |
| `src/carving.rs`, `carving/ellipsoid.rs` | Маски карвинга, эллипсоид |
| `src/prepared_files.rs` | Чтение `horizon-data.bin` |
| `src/{game_mode,dimension,level_key,level_id,connection_kind,neighbour_update,equipment_slot,use_animation,arm_pose,color,trading,no_ai,fast_hash}.rs` | Перечисления и утилиты |
| `src/bin/{parity,noise_parity,density_parity,geometry_parity,float_log_parity,tick_parity}.rs` | Дифференциальные зонды против Java |

## `horizon-mod-runtime`

| Путь | Назначение |
|---|---|
| `src/lib.rs` | `MAX_GUEST_CALL_BUDGET_MILLIS = 30_000`, список модулей |
| `src/attachments.rs`, `attachments/{index,index_key,lifetime,observer,query,resident}.rs` | Attachment-хранилище, COW-индекс, lookup, lifetime/observer/query |
| `src/byte_channel.rs` | MPSC-канал с бюджетом байтов |
| `src/capability_generations.rs` | Поколения capability-кэша |
| `src/dispatch_failures.rs` | Thread-local fence для guest dispatch |
| `src/registry_keys.rs` | Стабильные слоты ключей, теги, размерности, эффекты |
| `src/block_definitions.rs`, `block_entities.rs` | definition блоков, одноразовые client update fields |
| `src/subscribers.rs` | Подписки хуков, priority, битовые множества |
| `src/water_tickets.rs` | Session-only тикеты залитых областей |

## `horizon-mod-vocab` — корень и генерация

| Путь | Назначение |
|---|---|
| `src/lib.rs` | `#![deny(missing_docs/unsafe_code)]`, include сгенерированного |
| `src/host.rs` | include `mod_api_host_areas.rs` |
| `src/parts.rs`, `src/parts/*` | Parts и регистрация (см. ниже) |
| `src/world/*`, `src/item/*`, `src/wire/*`, `src/text/mod.rs` | См. ниже |
| `src/runtime.rs`, `runtime_environment.rs` | Установленные моды, `Flow`, poison sets, `Dist` |
| `src/payload.rs`, `payload/{typed,registrar}.rs` | Payload-протокол, токены, registrar |
| `src/testing.rs`, `testing/*` | FakeHost, фейковые реестры/уровни/игроки/сервисы, `with_dispatch` |
| `src/__private.rs`, `__private/{registry_installation,ingredient_parser}.rs` | Game-side адаптеры, identity инсталляции, парсер ингредиентов |
| `src/backend.rs`, `game.rs`, `built.rs`, `dispatch_scope.rs`, `attachment_queries.rs` | Инфраструктура границы движок/API |
| `src/strict_math.rs`, `java_math.rs`, `state_predicate.rs`, `sprite_source.rs`, `section_geometry.rs`, `visual_text.rs`, `mismatch_resolution.rs`, `particle_groups.rs`, `loot_callbacks.rs`, `preset_editor.rs`, `instance_directory.rs`, `math_profile.rs`, `hooks_tests.rs` | Supporting типы и тесты |
| `generated/mod_api_generated.rs` | `Hooks`, `HookId`, `Listener`, `HOOK_COUNT = 770`, хуки |
| `generated/mod_api_generated_host.rs` | Union-трейты Host/ServerHost/ClientHost/Backend’ы и ~731 метод хендлов |
| `generated/mod_api_host_areas.rs` | Список 49 area, prelude, макросы реализаций |
| `generated/parts_modules.rs` | Union `Registrar` (32), `CapabilityProviders` (5), installation снимки |
| `generated/wire_generated.rs`, `hook_id_variant_names.rs`, `capability_providers_generated.rs`, `mod_api_exports_*.rs` | Wire dispatch и экспорты |
| `build.rs` | Копирование `generated/` в `OUT_DIR`, подстановка пути |

### `vocab/src/host/` (49 area)

`advancements, block_entities, block_states, client_input, client_narrator, client_options, client_render, client_text, client_view, config, data_maps, displays, effects, entities, export, fluids, fluids_energy, item_entities, item_particles, items, keys, levels, living, math, menus, merchants, minecarts, mobs, mod_enchantments, mod_slots, mod_state, network, payload_tokens, payloads, players, raids, recipe_properties, recipes, replay, resources, screens, services, tags, text, world_edit, world_request, boss_bars, commands (в services)`.
Ключевые по объёму: `levels.rs` (1615), `players.rs` (1406), `entities.rs` (1087), `living.rs` (696), `draw.rs` (509), `items.rs` (492), `mobs.rs` (535).

### `vocab/src/parts/`

`shared.rs` (таблица Parts/Installed), `blocks.rs`, `items.rs`, `entities.rs`, `entity_types.rs`, `fluids.rs`, `effects.rs`, `particles.rs`, `menus.rs`, `block_entities.rs`, `attributes.rs`, `entity_attributes.rs`, `spawn_placements.rs`, `biome_modifiers.rs`, `biome_regions.rs`, `dimensions.rs`, `datapack_registries.rs`, `structures.rs`, `tickets.rs`, `game_rules.rs`, `custom_stats.rs`, `key_mappings.rs`, `settings.rs`, `command_arguments.rs`, `entity_selectors.rs`, `crash_sections.rs`, `arm_poses.rs`, `owned_namespaces.rs`, `energy.rs`, `capabilities.rs`, `capability_registration.rs`, `default_capabilities.rs`, `payloads.rs`, `client_requirements.rs`, `crafting_recipes.rs`, `recipe_serializers.rs`, `recipe_books.rs`, `registration_access.rs`, `registration_refusal.rs`, `shared/registration_state.rs`, `unions.rs.in`, `installation_tokens/` (46 файлов).

### `vocab/src/world/` (49)

`types.rs`, `phase.rs`, `biome.rs`, `biome_key.rs`, `biome_source.rs`, `biome_modifier.rs`, `biome_region.rs`, `density_function.rs`, `chunk_generator.rs`, `dimension.rs`, `structure_type.rs`, `structure_template.rs`, `terrain_view.rs`, `snapshots.rs`, `reload.rs`, `reload_order.rs`, `server_reload.rs`, `data_maps.rs`, `datapack_registry.rs`, `datapack_registry_set.rs`, `datapack_snapshot.rs`, `mod_chunk_tickets.rs`, `ticket_controller.rs`, `survival.rs`, `ground.rs`, `clock_adjustment.rs`, `custom_spawners.rs`, `criteria.rs`, `inside_write.rs`, `landing_write.rs`, `explosion_settings.rs`, `passage.rs`, `advancement_progress.rs`, `runtime_levels.rs`, `startup_progress.rs`, `server_console.rs`, `tags.rs`, `world_fluid.rs`, `diagnostics.rs`, `chunk_refusal.rs`, `read_error.rs`, `level_write_error.rs`, `package_details.rs`, `rotation.rs`, `scheduler.rs`, `map_decoration_types.rs`, `dimension_transition.rs`, `game_rule_value.rs`, `datapack_registry_fixture_support.rs` + тесты.

### `vocab/src/item/` (32)

`item_stack.rs`, `capability.rs`, `capability_cache.rs`, `energy_capability.rs`, `storage.rs`, `item_component_handlers.rs`, `transaction.rs`, `crafting.rs`, `recipe_rule.rs`, `recipe_property_validation.rs`, `recipe_book.rs`, `recipe_book_layout.rs`, `recipe_book_settings.rs`, `recipe_display.rs`, `menu.rs`, `menu_slot.rs`, `menu_slot_place.rs`, `mod_slots.rs`, `stations.rs`, `containers.rs`, `enchantments.rs`, `enchantment_damage.rs`, `tooltip_appender.rs`, `tooltip_element.rs`, `item_tooltip.rs`, `merchant.rs`, `item_attributes.rs`, `item_model_context.rs`, `placement_info.rs`, `types.rs` + тесты.

### `vocab/src/wire/` (17)

`mod.rs` (протокол/Writer/Reader/Wire), `wire_types.rs` (ручные кодеки), `wire_layout_tests.rs`, `fieldless_enum_goldens.rs`, `depth_tests.rs`, `wire_slots.rs`, `wire_handlers.rs`, `wire_resources.rs`, `text_tree.rs`, `tag_tree.rs`, `json_tree.rs`, `traits/*.import|export` + README.

## `horizon-mod-api`

| Путь | Назначение |
|---|---|
| `src/lib.rs` | `pub use mod_vocab::*`, минимальный мод в доке, phase_tests |
| `src/__private.rs` | initialize/install/install_parts/install_profile_spans/client_requirement |
| `src/load_state.rs` | thread-local PHASE, PACKAGES/REGISTRATION_DATA OnceLock |
| `src/testing.rs` | with_mods, with_recipe_types |
| `src/profiling.rs`, `profiler.rs`, `profiler/firefox.rs` | Публичный Guard, внутренний profiler, Firefox profile |
| `src/content/crash.rs` | Crash-аттрибуция, dispatch_scope::Backend |
| `src/equip_reads.rs`, `fluid_state.rs` | Быстрые чтения экипировки, таблица жидкостей |
| `src/parts/*` | 31 authoring-трэйт + shared/capabilities/diagnostics/owned_namespaces/registration_access + 13 registration_*_tests |
| `src/wire/wire_guest.rs`, `wire_resources.rs`, `static_strings.rs`, `prepared.rs` | Guest runtime, resource scope, static strings, prepared slots |
| `generated/*` | 4 сгенерированных файла (см. `01-structure-and-build.md`) |
| `build.rs` | Подключение `generated/` |

## `horizon-mod-api-macros`

| Путь | Назначение |
|---|---|
| `src/lib.rs` | `horizon_mod`, `horizon_part`, `__subscriptions`, `host_area`, `horizon_loop`, `if_installed!`, `replaceable`, ядро `expand` |
| `src/wire.rs` | derive `Wire` |
| `src/payload.rs` | derive `PayloadCodec` |
| `Cargo.toml` | proc-macro, syn(full, visit, visit-mut) |
