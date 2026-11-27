# 09 — `horizon-mod-api` (фасад) и макросы

Путь: `$SDK\api\crates\horizon-mod-api` (143 файла, ~25 086 строк) и `horizon-mod-api-macros` (4 файла, ~1 168 строк).

## Роль фасада

`Cargo.toml:6`: «the mod API: hooks, hosts, handles and parts, for native and WebAssembly mods». `src/lib.rs:1-10` задаёт модель: мод — Rust-крейт с `Hooks`; один исходник собирается нативно или в `mod.wasm`.

`src/lib.rs:63` — `pub use mod_vocab::*;`. Сверх словаря `api` даёт:

1. конкретную authoring-логику регистраций (`src/parts/`) поверх `PartRegistrar`;
2. машину фаз и снимки (`src/load_state.rs`, `src/__private.rs`);
3. guest-сторону WASM (`src/wire/`).

## Зависимости и features

`serde`, `serde_json` (`raw_value`), `log`, `bytemuck` (simd, derive), `glam` (std), `horizon-mod-vocab`, `horizon-mod-runtime`, `horizon-core`, `horizon-mod-api-macros`. Features: `testing = ["horizon-mod-vocab/testing"]`, `wasm-guest`.

## Proc-макросы (`horizon-mod-api-macros/src/lib.rs`)

| Макрос | Строки | Назначение |
|---|---:|---|
| `PayloadCodec` derive | `:5-16` | `encode/decode/schema`; схема — детерминированный FNV-хэш имён/типов полей (`payload.rs:231-240`), тег варианта var_int; поддерживает `crate`, `bound`, рекурсивные generics |
| `Wire` derive | `:18-27` | `MIN`, `LAYOUT_SEED`, `layout`, `put`, `put_owned`, `take`; struct record/tuple/unit, enum с u32-тегом, рекурсия детектится через `layout_name("recursive")`; `#[wire(via=T)]`, `#[wire(crate=…)]`, `internal_field_layouts`; заимствованные поля запрещены, кроме `&'static str` |
| `horizon_mod` | `:332-342` | `expand(..., export=true)` — подписки, `hooks()`, wasm-экспорт |
| `horizon_part` | `:344-359` | `expand(..., export=false)` — scoped-подписки 7 part-трейтов |
| `__subscriptions` | `:393-398` | скрытый вариант для внутренних фикстур |
| `host_area` | `:265-330` | генерирует default’ы методов хостов из `#[access(Level)]`, определяет родительский union по суффиксу трейта |
| `horizon_loop` | `:361-391` | маркер staged loop (проверяет name и side), перечисляется в `loops.json` |
| `if_installed!` | `:400-438` | один guard: `#[cfg(feature=name)]` на native + feature и `is_loaded` в WASM (absent library traps) |
| `replaceable` | `:440-465` | маркер для staged function replacement |

Вспомогательные: `cfg_meta/cfg_attributes` (`:36-65`), `ListenerOptions` (`:67-110`), ядро `expand` (`:116-263`).

## Guest-WASM (`src/wire/`)

- `wire_guest.rs:15-37` — `host_import!`: на WASM каждый вызов — отдельный импорт модуля `horizon` с именем `Owner::method#hash` (например `DrawContext::size#1c0f499b12e2cfe6`); на нативе — тестовый `host(id,args)`. Хэш в имени означает, что хост отвергнет мод с изменённым вызовом.
- `Guest` (в сгенерированном файле) — 230 trait-impl’ов (`Host`, `ServerHost`, `ClientHost`, `Backend`, `BackendMut`, `DrawContext`, `LevelHost`, …); каждый метод сериализует аргументы через `Writer`, вызывает импорт, декодирует ответ.
- `Keep`/`kept` (`:58-83`, `:612-630`) — арена заимствованных возвратов на время вызова.
- `StaticStrings` (`:85-172`) — кэш id→`&'static str` с проверкой определения и group-бюджетом (`cache_charge = (bytes+32)*8`).
- `Runtime` (`:174-202`) — pending input, replies по глубине, Keep, пул буферов (≤64 буферов ≤1 МиБ).
- **Group state** (`:209-371`): 32 machine word (`GROUP_WORDS`), экспорт `horizon_group_state`; слова `WORD_HANDLERS=0`, `WORD_BUDGET=1`, `WORD_EVICTING=2`, `WORD_EVICT=3`; бюджет 256 МиБ; `EvictingAlloc` — allocator вызывает eviction-колбэки при OOM и повторяет alloc.
- `Handlers` (`:374-398`, `:632-679`) — таблица trait-object handlers, общая для участников группы wasm.
- Транспорт: импорты `horizon::host`, `horizon::host_reply` (`:510-557`); нативный тестовый транспорт `set_transport` (`:559-610`).
- `run(id)` (`:735-812`): panic hook отправляет текст на хост; спец-id `INIT` → `install_guest_packages`, `RELEASE` → release, `CALLS` → layouts, остальное → `dispatch`; результат — длина ответа или `REFUSED` + причина. Сгенерированный `hook` — match на ~868 ветвей; `register` (id `298834414`) декодирует `RegistrationContext`, вызывает метод и пересылает warnings/refusals обратно.
- Экспорты ABI: `horizon_layout()` → `*crate::wire::LAYOUT`, `horizon_in(len) -> *mut u8`, `horizon_hook(id) -> u64` (упаковка `(pointer << 32) | len`) — только `#[cfg(target_arch = "wasm32")]` (`wire_guest.rs:1112-1132`).
- `wire_resources.rs` — мост trait objects: `ResourceCodec::{store,load,refused}`, `ScopeToken`, `ScopeLease`, `ResourceScope` с generations, `native_root`; `initialize()` = `resources::ensure_installed()` (`lib.rs:70-72`).
- `static_strings.rs:5-24` — bounded `HashSet<&'static str>`, `Box::leak` для канонических строк.

## Authoring-регистрации (`src/parts/`)

31 authoring-трэйт реализован одной строкой `impl Registrar for PartRegistrar {}` (`parts/mod.rs:12`). Список файлов подключается не вручную, а через `include!(OUT_DIR/parts_registration_modules.rs)` (`parts/mod.rs:11`), источник — `generated/parts_registration_modules.rs:1-57`.

Ключевые файлы и строки impl:

| Файл | Что регистрирует |
|---|---|
| `arm_poses.rs:4` | `register_arm_pose` (namespace, uniqueness, both/offhand) |
| `attributes.rs:4` | `declare_attribute`, `widen_attribute_bounds` |
| `biome_modifiers.rs:115`, `biome_regions.rs:4` | data-path declarations |
| `block_entities.rs:328+` | type key, declare type, attach part/state, capability, expand parts |
| `blocks.rs:18+` | `block_key`, `attach_block_part`, `attach_block_part_tag`, `provide_block_capability` |
| `capability_registration.rs:79` | coverage-запросы, proxyable, read-функции |
| `command_arguments.rs:4` | `add_command_argument` |
| `crafting_recipes.rs:3,192` | `register_recipe_type`, `add_recipe_serializer`, validate |
| `crash_sections.rs:4` | `crash_section`, `crash_header` |
| `custom_stats.rs:4`, `settings.rs:51` | stats/settings |
| `datapack_registries.rs:4` | declare schema |
| `default_capabilities.rs:37` | block_container/fluids/energy, item_container |
| `dimensions.rs:32` | dimension, chunk_generator, biome_source, density_function_type |
| `effects.rs:127`, `particles.rs:4` | keys |
| `entities.rs:150`, `entity_types.rs:4`, `entity_attributes.rs:127`, `entity_selectors.rs:7` | entity parts/types/attributes/selectors |
| `fluids.rs:566+` | fluid_key, declare_fluid/world_fluid, attach_fluid_part |
| `game_rules.rs:4,208` | categories, bool/int rules |
| `items.rs:1890+` | item_key, attach part/tag, capability, place_provider, tooltip appender (самый большой файл, 81 785 байт, в основном тесты) |
| `key_mappings.rs:30`, `menus.rs:7`, `recipe_books.rs:4` | mappings, menu recipe book, book type |
| `payloads.rs:152,23` | add_payload/typed/client_handler/raw + declare_payload |
| `registration_refusal.rs:4,27` | refuse/warn + rollback checkpoint |
| `spawn_placements.rs:87`, `structures.rs:69`, `tickets.rs:72` | declarations |

Вспомогательные: `capabilities.rs` (PartRegistrar::capability, `:13-105`), `diagnostics.rs`, `owned_namespaces.rs`, `energy.rs` (тесты), `registration_access.rs`, `shared.rs` (PartRegistrar, register_all, install_parts, install_registrar).

13 `registration_*_tests.rs` покрывают side effects, метаданные блоков, пивоварение, capability, эпохи, identity, item model, particles, value-тесты.

## Машина состояний и шлюз движка

`src/load_state.rs`: thread-local PHASE, `PACKAGES: OnceLock<Arc<[PackageInfo]>>` (`:25`), `REGISTRATION_DATA: OnceLock<RegistrationData>` (`:97`), `install_packages/install_guest_packages` (`:80-95`), `phase_snapshot/set_phase` (`:138-143`), тестовые `with_test_packages/with_test_registration_data`.

`src/__private.rs`: `initialize()` = crash::ensure_installed + wire::initialize (`:27-30`); `install(mods)` (`:35-38`); `install_parts(mods,schema,dimension_shape)` (`:7-14`); `install_profile_spans(provider)` (`:18-22`); `client_requirement(id)` (`:127-144`).

`src/content/crash.rs:121-143`: `dispatch_scope::Backend` получает `unresolved_fluids`, registration, diagnostics, enter/leave, profiler_enabled, current_converted, set_detail/clear_detail/details, current_phase/phase_state, packages, registration_data. Установка идемпотентна через `OnceLock<Result<(), &'static str>>`.

`src/equip_reads.rs`: `EquipReadSet/Guard`, `cached_equip_*` — call-scoped быстрые чтения экипировки без вызова хоста, `no wire`, process-local.
`src/fluid_state.rs`: `Table` с names/slots/utf16_slots, `MAX_IDS=4096`, `MAX_ID_BYTES=256`.

## Профилирование

1. Публичное (`src/profiling.rs`, native-only): `Guard #[must_use]` (`:9-14`), `guard(name)` (`:16-22`) через `PROVIDER: OnceLock<fn(&'static str)->Option<Box<dyn Any>>>`; `install(provider)` (`:24-26`).
2. Внутренний (`src/profiler.rs`, 25 336 байт): `THREADS=64`, `CALLS=4096`, `Record {mod_id,hook,part,nanoseconds}`, `Aggregate` с 64 бинами логарифмической гистограммы, `Report::summary()` сортирует моды по total, `firefox_profile()` кодирует Gecko Profile format 37 (≤8 МиБ, markers без выдуманного call tree).

## Тесты и фикстуры

`src/testing.rs` (44 строки): `with_mods(mods,f)` (`:4-12`) — инициализация, controllers, `with_controller_tables` + `with_dispatch`, unwind восстанавливает таблицы; `with_recipe_types(ids,f)` (`:14-44`).

Фикстуры — один файл на группу методов (`parts/blocks_fixtures/README.md:1-9`): новый `.rs` просто добавляется в каталог, build-script подхватывает его через список include; **нельзя редактировать общий список**. `generated/shared_fixtures.rs:1-17` (Doubler, FixtureContent, FakeHost, Level, NoHost, Lie, Connector, Gauge, rule_schema, install_parts_fixture, game_thread); `generated/blocks_fixtures.rs:1-50` (50 фрагментов routing/tag/game-thread тестов). Отдельно `parts/payloads/tests.rs`, `typed_tests.rs`, `parts/menus/book_tests.rs`.

`lib.rs:101-115` — `mod phase_tests`: проверка, что общие сервисы кадра (messages, players, levels, commands) не читают гостевую фазу.
