# 07 — Регистрация, parts, capabilities, payload, рецепты

Каталог: `$SDK\api\crates\horizon-mod-vocab\src\parts\` (authoring-сторона — в `$SDK\api\crates\horizon-mod-api\src\parts\`). Сгенерированный список модулей: `vocab/generated/parts_modules.rs:1-76`, `api/generated/parts_registration_modules.rs:1-57`.

## Union `Registrar` (32 трейта)

Источник: `vocab/src/parts/unions.rs.in:1-7`, результат: `generated/parts_modules.rs:83`. Список:

ArmPoses, Attributes, BiomeModifiers, BiomeRegions, BlockEntities, Blocks, CapabilityRegistration, CommandArguments, RecipeSerializers, CrashSections, CustomStats, DatapackRegistries, DefaultCapabilities, Dimensions, Effects, Entities, EntityAttributes, EntitySelectors, GeneralTypes, Fluids, GameRules, Items, KeyMappings, Menus, Particles, Payloads, RecipeBooks, RegistrationRefusal, Settings, SpawnPlacements, Structures, Tickets.

Union `CapabilityProviders` (`unions.rs.in:8-13`, `parts_modules.rs:89`): Blocks, Capabilities, DefaultCapabilities, Entities, Items.

## Таксономия модулей `parts`

### Присоединение parts и scoped dispatch

| Модуль | Назначение |
|---|---|
| `shared.rs` (686) | Таблица `Parts`/`HookParts`, `Attached<P>`, tag-разрешение, потоковые таблицы, worldgen-публикация, lookup, `Installed: OnceLock` |
| `blocks.rs` | `block_part`, `block_part_tag`, маршрутизация по `BlockKey`, pure-флаг explosion resistance |
| `block_entities.rs` | типы block entity, их Part, state, transform для structure placement, capability-провайдеры |
| `items.rs` | `item_part`, `item_part_tag`, tooltip-appenders, `ItemPlace`-провайдеры, `ItemKeyError`, prepare equip parts |
| `entities.rs` | `entity_part` (native-only), goals при каждом `Mob` construction, entity capabilities, lookup с предупреждением вне game-потока |
| `entity_types.rs` | general entity types: лимиты/категории/политики |
| `fluids.rs` | `fluid_key`, `declare_fluid`, `declare_world_fluid` (создаёт `flowing_<path>`), `fluid_part` |
| `effects.rs` | `effect_key`, `resolved_effects` |
| `particles.rs` | `particle_key` |
| `menus.rs` | `menu_part`, `menu_recipe_book`, `menu_listens` |

### Декларации данных

`attributes` (declare_attribute, widen_attribute_bounds), `entity_attributes`, `spawn_placements`, `biome_modifiers` (эмуляция `data/<ns>/neoforge/biome_modifier/*.json`), `biome_regions`, `dimensions` (register_dimension/chunk_generator/biome_source/density_function_type — последние три в WASM паникуют), `datapack_registries` (плоская схема полей), `structures`, `tickets`, `game_rules` (bool/int), `custom_stats`, `key_mappings`, `settings`, `command_arguments`, `entity_selectors` (запрет ванильных p/a/r/s/e/n), `crash_sections`, `arm_poses`, `owned_namespaces`, `energy.rs` (пустой; энергия в `item/energy_capability.rs`).

### Capabilities / payload / рецепты

`capabilities.rs`, `capability_registration.rs`, `default_capabilities.rs`, `payloads.rs`, `client_requirements.rs`, `crafting_recipes.rs`, `recipe_serializers.rs`, `recipe_books.rs`.

### Инфраструктура

`registration_access.rs` (граница холодной регистрации), `registration_refusal.rs` (refuse/warning transport, `MAX_LOADING_WARNINGS = 16`), `shared/registration_state.rs` (`Installed`), `unions.rs.in`, `installation_tokens/` (46 файлов — «холодные» конструкторы и валидаторы opaque-токенов), `api/src/parts/registration_*_tests.rs` (13 файлов тестов).

## Ключи и installation tokens

Внутренний ключ — opaque `u32`-слот: `BlockKey`, `ItemKey`, `FluidKey`, `EffectKey`, `ParticleKey`, `BoolGameRuleKey`, `IntGameRuleKey`, `BlockEntityTypeKey`, `EntityTypeKey`, `DimensionKey`, `TicketController`, `CustomArmPose`, `RecipeBookTypeKey`. Холодные конструкторы/валидаторы — в `parts/installation_tokens/*.rs` (`block_key.rs:3-15` и др.). `validate_*` проверяет принадлежность к текущей registration/installed epoch.

`Installed` (`shared/registration_state.rs:4-50`) — иммутабельный снимок всех деклараций и resolved-таблиц в `OnceLock`. Идентичность инсталляции: `registry_installation_identity()` (`__private/registry_installation.rs:10-23`) возвращает `(mods_ptr, Option<parts_ptr>)`; пока идёт регистрация, parts-идентичности ещё нет.

## Отказ и валидация

- `owned_declaration_id` (`owned_namespaces.rs:4-34`) — единственное место проверки владения namespace (включая namespace из манифеста).
- `RegistrationContext::refuse` (`:80-93`) — первый reason побеждает, обрезка до 4096 UTF-8 байт по границе символа, все декларации мода отбрасываются.
- `warn` (`:95-104`) — первые 16 `LoadingMessage`.
- `own_declaration` (`:38-78`) квалифицирует ссылки `Block::{block_item,pick_item,wall_block,base_block}` и `Item::{crafting_remainder,block}`.
- Типичные отказы: чужие/мальформатные/дубли id, нефинитные числа, два part одного `type_name` на объекте, wrong side, пустые списки, неизвестная категория.
- Load-time отказы: `ResolvePartsError`, `ItemKeyError`, `GeneralEntityRegistrationError`, `AttributeRegistrationError`, `GameRuleError`, `BiomeModifierError` — называют мод, а не паникуют.

## Система capabilities

**Ключи:** `CapabilityKey<T>` (block), `ItemCapabilityKey<T>`, `EntityCapabilityKey<T,C>`; значения `Capability<T> {handler: Box<T>, owner: Option<&'static str>}`.

**Провайдеры:**

- `BlockCapabilityProvider<T>` (`block_entities.rs:2-19`) — `&mut dyn ServerHost` + `BlockSide`;
- `ItemCapabilityProvider<T>` (`items.rs:61-77`) — `&ItemPlace`;
- `EntityCapabilityProvider<T,C>` (`entities.rs:2-19`) — `EntityRef` + контекст.

Erased-формы хранятся в `providers_of` (`capabilities.rs:86-98`, генерируется из `capability_providers_generated.rs`), включая `OwnProvider` (`:20-32`).

**Таблица:** `HashMap<&'static str, HashMap<Box<str>, Vec<CapabilityPart<P>>>>` (`capabilities.rs:2`). `CapabilityPart` хранит `mod_id`, `mod_index`, `type_name`, `before_game`, `order`, provider. Категории `ProvidedBy::{BlockEntity,Block,Item,Entity}` (`shared.rs:133-143`).

**Порядок:** `before_game: bool` — провайдер спрашивается до ответа игры; остальные — после. Для блока объединяются провайдеры block entity и блока: `next_merged` (`capabilities.rs:50-84`), курсор `u32` хранит два 16-битных индекса, `MAX_PROVIDERS_AT = u16::MAX`. `ask_providers` (`:122-155`) — «первый ответил — победил»: `Answer::{Mod(Capability{owner}), Game, Nobody}`. Отключённые моды пропускаются через `mod_index_on`.

**Регистрация:** `r.block_capability[_before_game]`, `block_entity_capability`, `item_capability`, `entity_capability`. Пример из доков:

```rust
r.block_capability(&ITEMS, &bin, |_, _, _, _| Some(Box::new(Voids)))
```

Блок может измениться между выбором провайдера и вызовом — перепроверка `at.level.block(host, at.pos) != block → None` (`blocks.rs:119-127`).

**Метаданные:** `block_capability_names/proxyable/proxyable_names(host)`, `set_capability_proxyable` (повтор той же метки разрешён, противоречие отказ).

**Default capabilities** (`default_capabilities.rs`): `block_container`, `block_fluids`, `block_energy`, `item_container` — декларации встроенных провайдеров; ванильные блоки должны использовать `block_capability`.

## Payload-система

`parts/payloads.rs` (290 строк) — load-owned raw registry.

- `Registered` — owner, owner_index, server/client handlers, `Arc<AtomicBool>` для `server_panicked`/`client_panicked`.
- `Payloads`: `phases: [HashMap<String,Registered>;2]` (0 = Configuration, 1 = Play), `raw`, `typed`, **`load: u64`** (никогда 0; токены другой загрузки устарели).
- `TypedSlot {id, protocol, direction, schema, owner_index}`.
- `PayloadReceiver::enabled()` = мод включён И callback не паниковал. При panic — `catch_unwind`, флаг, callback **навсегда** отключается для всех соединений.
- `Payloads::declarations()` — нормализованные одно-протокольные декларации; `handler(id, protocol, direction)` — Bidirectional не резолвится.
- `check_token` сверяет `load`, direction, id/protocol/schema, owner. Отказ регистрации даёт `load = 0` → все токены stale.
- `validate_client_handlers()` — dedicated server не требует неиспользуемых client callbacks, но клиент обязан иметь их для всех не-ToServer деклараций.

## Рецепты и ингредиенты

- `crafting_recipes.rs`: `CraftingGrid` (row-major, 1..=3), `CraftingRecipeValue` (opaque Wire, лимит 1 МиБ), `CraftingRecipeCodec<T>` (encode/decode), `CraftingRecipeKind` (`codec`, `decode(json)` без поля `type`, `write`, `matches`, `assemble` counts 1..=99, `remaining_items`), `CraftingRecipeHandler` (type-erased portable dispatch), `TypedKind<K>`. Регистрация: `register_recipe_type`, `add_recipe_serializer`.
- `recipe_serializers.rs`: `RecipeSerializer` для read-only типов, `ReadOnly<S>` (matches=false, assemble=None), `Raw` (сохраняет JSON-объект как String).
- `recipe_books.rs`: `recipe_book_type(id)` — явный namespace, ≤256 байт, ≤1024 книг, не `minecraft`, замораживается до загрузки игроков.
- `__private/ingredient_parser.rs` (343 строки): NeoForge-ингредиенты → NBT: `neoforge:compound`, `intersection`, `difference`, `block_tag`, `components` (с `!` removal и `strict`), `custom_display`, кастомный тип через callback; `neoforge:resolved_items`.

## Клиентские требования

`client_part(owner)` ищет первую client-подписанную part мода; `client_bound(owner)` — обязательный payload. `__private.rs:127-144` объединяет источники в строку; движок отказывает server-only пакету, если есть client-требование.
