# 08 — Мир, предметы, wire/WASM-ABI, текст

Каталог: `$SDK\api\crates\horizon-mod-vocab\src\`. `lib.rs:1-25`: `#![deny(missing_docs)]`, `#![deny(unsafe_code)]`, `extern crate self as mod_api`; публичный API собирается через `include!` из `generated/`.

## 1. `world/` — 49 файлов, ~11 700 строк

`world/mod.rs:3-60`: большинство модулей `pub(crate)`; `biome`, `ground`, `mod_chunk_tickets`, `rotation`, `survival` — `#[doc(hidden)] pub`; `snapshots` — публичный.

### Мироген-интерфейсы (чистые функции, без Host)

Все три вызываются параллельно на worldgen-воркерах: `Send + Sync`, immutable, детерминированы от seed/позиции, panic = crash с именем мода.

- **`BiomeSource`** (`world/biome_source.rs:17`): `possible_biomes() -> Vec<String>` (минимум один), `noise_biome(quart:[i32;3], seed:i64) -> u16` (quart = блок >> 2; индекс по списку, выход за границы «заворачивается»). Должен быть allocation-free — опрашивается для каждой 4×4×4 ячейки.
- **`DensityFunctionType`** (`world/density_function.rs:15`): `decode(&str) -> Result<Arc<dyn DensityFunction>, String>`. **`DensityFunction`** (`:28`): `range() -> [f32;2]` (конечный, min≤max, ±1e6; игра использует interval-арифметику), `varies_with_y()`, `sample(pos,seed)`, `fill(origin,step,count,seed,out)` (порядок y→x→z). Запрещены panic/NaN/выход из range.
- **`ChunkGenerator`** (`world/chunk_generator.rs:76`): `build_terrain(&mut dyn ChunkAccess)` + `vanilla_stages()` (флаги surface/carvers/structures/features; structures до, surface→carvers после, features на FEATURES). `ChunkAccess` (`:18`) даёт metadata/pos/level/seed/min_y/height/state/state_with/set_block; state* рекомендуется резолвить до цикла.

### Биомы как данные

- `biome.rs`: `SpawnEntry`, `BiomeColors` (0xRRGGBB grass/foliage/dry_foliage/water), `BiomeEffects`, `BiomeProperties` (базовая температура). Помечены `exhaustive`.
- `biome_key.rs:10`: `(slot:u32, generation:u64)`; чужие/устаревшие → `WrongGeneration`.
- `biome_modifier.rs`: 11 ванильных шагов декорации; 9 вариантов `BiomeModifierOperation` (Add/RemoveFeatures/Spawns/SpawnCosts/Carvers, ModifyBiome); `check()` валидирует namespace/шаги/границы/финитность/24-bit цвета/вероятности; `json()` (`:381`) рендерит в NeoForge-совместимый JSON (`neoforge:add_features`, `horizon:modify_biome`, `null` = removal).
- `biome_region.rs:14`: multi-noise регион, вес 1..1000 (ванильный 10), сортировка по `(mod_id,id)`.

### Размерности и структуры

- `dimension.rs`: `NOISE_GENERATOR`, `BiomeSourceKind::{Fixed,Checkerboard,MultiNoise,End,Points}`, `BiomePoint` (6 климатических интервалов [-2,2]), `DimensionSettings` (min_y/height/logical_height, generator, biome source, coordinate_scale, ambient_light, gameplay-флаги, sky/fog/cloud, day_cycle), default Overworld; `LevelDimensionType`.
- `structure_type.rs`: `StructureType` с `find_generation_point(&mut dyn GenerationContext)`, обязательным `load_piece(metadata,tag)` (сохранённый piece не регенерируется), `after_place`. `StructurePiece` (bounding box, beardifier, post_process, additional save data — тег пишет движок). `StructureRandom` повторяет vanilla nextInt/nextLong/nextFloat/nextDouble/nextBoolean. `GenerationContext`/`PieceContext` дают height/column/noise/random/запись блоков; запись вне `chunk_box` игнорируется.
- `structure_template.rs`: `StructureRotation`, `StructureMirror`, `StructureTemplateSnapshot`.

### Снимки

`world/snapshots.rs` — всё owned: `PlacementContext`, `LootStack` (signed count/damage, компоненты, enchantments, ordered patches где `None` = removal), `LootContext` (queried_table_id пишется после всех вложенных роллов), `LootTool/Entity/Damage/Place/Level`.

### Reload

- `reload.rs`: `ReloadCore<L>` с границами first/anchor/last, уникальностью имени **и объекта** (`addr_eq`), записью первой ошибки; `prepare_listeners` (`:338`) и `apply_listeners` (`:375`): **все prepare до всех apply**, ошибка отбрасывает pending apply, паника фатальна с атрибуцией; `ReloadApply::new(closure)` превращает FnOnce в идемпотентный publish.
- `reload_order.rs`: топологическая сортировка с приоритетами 0 (до ванили)/1/2 (после), детерминированные ties, точное выделение цикла.
- `server_reload.rs`: `ServerReloadContext`, `ServerReloadListener::prepare` (без изменения живого состояния), `add_listener/add_retained/dependency`, typed `ListenerKey<T>`, `RetainedListeners`.

### Data maps и datapack-реестры

- `data_maps.rs`: трейт `DataMap` (запечатанный `DataMapEntry` через приватный `Entry`), `typed_entries!` для GameEvent/Item/Block/Fluid/Effect/EntityType/Enchantment/BlockEntityType + BiomeKey/ProfessionKey. Latest file wins, `#tag`, replace/remove, conditions. Server-only, не синхронизируется.
- `datapack_registry.rs`: плоская схема полей (`DatapackFieldKind::{Bool,Int,Float,Text,Identifier,Reference}`), `DatapackRegistrySync::{ServerOnly,Required,Optional}`, `check_schema`, `entry_file` → `data/<entry_ns>/<registry_ns>/<registry_path>/<entry>.json`, `decode_entry` (serde recursion 128).
- `datapack_registry_set.rs`: лимиты `MAX_DATAPACK_ENTRY_BYTES = 1 MiB`; `DatapackCandidate::build` — только победившие файлы, снятие `neoforge:conditions`, forward references, trial-encode snapshot до commit; atomicity.
- `datapack_snapshot.rs`: `MAX_SNAPSHOT_BYTES = 64 MiB`, `MAX_SNAPSHOT_REGISTRIES = 256`, `MAX_SNAPSHOT_ENTRIES = 65536`; generations, offer/decode, проверка схемы клиентом (Required registry без схемы = disconnect).

### Фазы и прочее

`phase.rs` (1094 строки) — `ModPhase`, `PhaseOwner`, `LoadAccess`, `PackageInfo`, `RegistrationData`, `LoadedMods`, `RegistrationContext`, `DataLoadContext`, `LoopContext`, `OwningLoop`, `WorldgenHost`, `OwningWorldgen` (подробнее в `03-lifecycle.md`).

`types.rs` (1639): `DimensionKey`, game rule keys, `LevelDimensionShape`, `FluidState`, `PortalShape`, `WorldEpoch`, `GlobalPos`, `LevelRef`, `WaterTicket`, `RaidRef`, `ChunkRef`, `ChunkStatus`, `ChunkTicketLevel`, `LightLayer`, `FeatureFlags` (пустой = `minecraft:vanilla`), взрывы (`ResistanceCells::MAX=262144`, `MAX_POSITIONS=65536`), спавн-семейство, `ClipHit`, `TickId`, `WorldPhase`, `TriState`, трейты LevelHost…LevelWriteHost.

`mod_chunk_tickets.rs`: `TicketOwner`, `ModTicket`, `TicketSet`, `TicketValidation`, `ControllerTickets` — видит/удаляет только тикеты своего мода. `survival.rs`: нативные `can_survive_v2`, `may_place_on_v2`, `can_sustain_plant_v2` (одни таблицы на воркере и серверном треде). `ground.rs`: `GroundProvider` + native hooks. `inside_write.rs`: отложенные эффекты с фиксированным `EFFECT_ORDER`, flush по шагам ванили; мёртвая entity останавливает применение. `runtime_levels.rs`, `scheduler.rs` (MAX_PENDING_TASKS=4096), `server_console.rs`, `diagnostics.rs`, `tags.rs`, `world_fluid.rs`, `clock_adjustment.rs`, `custom_spawners.rs`, `criteria.rs`, `advancement_progress.rs`, `passage.rs`, `explosion_settings.rs`, `terrain_view.rs`, `startup_progress.rs`.

## 2. `item/` — 32 файла, ~5 900 строк

### ItemStack (`item_stack.rs`)

- `Component {id, decode(&Tag), encode(Value)->Tag}`; `Components` — owned patch (`Compound`), `#[wire(internal_field_layouts)]`.
- `ItemStack {item: ItemKey, count: NonZeroU32, damage: Option<u32>, components: Option<Arc<Components>>}`. Пустой слот = `None`. Патчи **copy-on-write**: клон считает ссылки, первая запись копирует буфер; сравнение общих патчей — pointer compare. Лимиты проверяет **игра на write boundary**, не рекорд.
- Damage: `damage_component()` (`Some(0)` = явный нуль, `None` = наследование), `set_damage` снимает `!minecraft:damage`, `clear_damage` пишет removal, `apply_components` нормализует атомарно, `copy_component_from` различает own value/removal и default, `set_components` — wholesale replacement.
- Ошибки: `StackError::{Empty,CountOverflow,InvalidDamage,ConflictingDamage}`, `StackWriteError::{Text,Unavailable,UnknownItem,CountExceeded,DamageExceeded,InvalidMaximum,EmptyEngineStack,InvalidComponents,InvalidEffectPayload,StackableDamageable}`.
- NBT: `from_nbt` (unknown id/zero count/malformed damage → None), `to_nbt` (только presence components), `set_display` через `Host::text_to_nbt`, `MAX_LORE_LINES = 256`.

### Capabilities и транзакции

- `CapabilityKey<T>` (`item/capability.rs:17`), `BlockSide`, `Capability<T> {handler,owner}`, `checked()` (answer > asked → warn + abort), `is_proxyable`. `ITEMS` = `horizon:items` над `ResourceHandler<ItemResource>`; `LevelRef::capability` (`item/capability.rs:174-223`): `before_game → игра → остальные`.
- `ENERGY`/`ITEM_ENERGY` (`energy_capability.rs`): `EnergyHandler`, `move_energy`, `is_full`, `comparator_signal = 1 + floor(14*amount/capacity)`, готовые `Empty/Infinite/Voiding/LimitingEnergyHandler`.
- `STORAGE` (`item/storage.rs:191`): Horizon-специфичный bulk-вариант; `ItemStorage` по видам с 64-битными количествами, `StoragePage` (`MAX_STORAGE_PAGE=256`), `transfer/transfer_matching` (ровно 4 handler-вызова). Доки честно указывают, где `ITEMS` дешевле.
- `Transaction` (`item/transaction.rs:18`) — 64-битный write token; `TransactionSeal` — write+close токен только у открывшего; `TransactionLifecycle::{None,Open,Closing,RootClosing}`; `run_transaction` (`:163-188`) — RAII commit/abort, вложенность, panic → abort.

### Крафт, меню, тултипы

- `crafting.rs`: `Ingredient {HashSet<String> items, order, custom, children, rule, display}`, `Shape::{Compound,Intersection,Difference,CustomDisplay}`, `Recipe`, `RecipeInput`, `RecipeLookupError::{…,NotMatchable}`, `RecipeMatch`.
- `recipe_rule.rs`: 15 динамических правил (Stonecutting, Smithing Transform/Trim, BannerDuplicate, ShieldDecoration, Transmute, Dye, Imbue, BookCloning, Firework Rocket/Star/StarFade, MapExtending, DecoratedPot, RepairItem); результаты считает `LevelRef::recipe_for`.
- `recipe_book*.rs`: `RecipeBookCategory`, `RecipeBookTypeKey`, `RecipeBookLayout` (Crafting/Furnace/Stonecutter/Smithing, ≤256 слотов, валидация geometry/role/overlap).
- `menu.rs`: `MenuClick`, `SwapWith`, `MenuReplace`, `SlotView`, `AnvilUpdate`, `AnvilCraft`, `MenuContainer`. `menu_slot.rs`: `MenuSlotBacking`, `MenuSlotKind`; `MenuSlotPlace::{HeldItem,EntityItems}` — слоты мода без блока через capability, авто-закрытие при исчезновении хранилища.
- `containers.rs`: `ModBlockEntity` + `ModRevision` (каждое `DerefMut` инкрементирует revision), `ModContainer`, `ModFluidTanks`, `ModEnergyBuffer`.
- `tooltip_appender.rs`: `TooltipPlacement::{BeforeAll,Before,After,AfterAll}` только 23 ванильных якоря; `item_tooltip.rs`, `tooltip_element.rs`.
- `mod_slots.rs`, `stations.rs`, `enchantments.rs`, `merchant.rs`, `item_attributes.rs`, `types.rs` (ItemKey, MenuKey, EnchantmentKey, ArmorHurt, ItemEnchantments, InteractionResult, ClientMiningPrediction и др.).

## 3. `wire/` — 17 файлов, ~10 500 строк. WASM-ABI

- `wire/mod.rs` (1693): little-endian, self-delimiting. `u32`-длина перед элементами, `Option` — tag byte, enum — u32 case, record — поля по порядку. Читатель проверяет длины/теги/UTF-8/глубину, «никогда panic, никогда allocation больше входа».
- Протокольные константы: `CORE_VERSION=1`, `INIT/RELEASE/HOST_RELEASE/HOST_LOG/CALLS/PREPARE/RELEASE_PREPARED`, `MAX_PREPARED_SLOTS=4096`, `POINTS=0x8000_0000`, `POINT_SUBSCRIPTIONS=0xBFFF_FFFF`, `REFUSED=u32::MAX`, `GROUP_WORDS=32`, `GROUP_BUDGET_BYTES=256 MiB`, `MAX_STATIC_STRINGS=4096`, `MAX_STATIC_STRING_BYTES=256`.
- `MAX_DEPTH: u16 = 32` для структурных кодеков; Tag/Text используют stack-independent кодеки и сохраняют ванильную глубину 512.
- `Writer` (`:200`) с `limit()` (`:235`), `Reader` (`:520`) с depth-полем. `Wire` trait (`:710`): `layout(&mut Vec<&'static str>) -> u64` (защита от mutual recursion через visiting), `put/put_owned/take`; FNV-подобные `layout_name/seed/mix` (`:633/647/671`).
- Обёртки: `Record`, `Refused`, `Fields/ReadOnly/FieldSet`, `Append`, `Put`, реализации для Option/Result/Vec/Arc/Box/BTreeMap/HashMap/tuples/Duration.
- `wire/wire_slots.rs`: `Id(pub u64)` = generation<<32 | index; `Slots<T>` — generational slot map, generation 0 зарезервирован.
- `wire/wire_resources.rs`: `ResourceAccess {intern,store,load,refused}`; `wire_handlers.rs`: макросы `arc_handler!/handler!` — trait objects идут через resource scope, не как состояние; список из ~30 traits (Hooks, ReloadApply, StructureType/Piece, Block/Item/Menu/FluidPart, listeners, EnergyHandler, ItemStorage, capability providers, dyn Any).
- `wire/traits/*.import|export` (14 файлов) — machine-consumed роли для генератора call-table, не value layout.
- `wire/wire_types.rs` (1823): ручные кодки ~45 типов (InsideEffect, StoragePage, FeatureFlags, LoadedMods, RegistrationContext, Identifier, JavaString, ItemStack, ItemPlace, TicketController, Tag, serde_json::Value, BlockPos/Direction/EquipmentSlot/…, attachments, BiomeKey).
- `wire/text_tree.rs` (Wire for Text через TextForm), `tag_tree.rs` (CONTAINERS=512, ширина compound не расходует стек), `json_tree.rs` (лексический preflight до serde-рекурсии), `depth_tests.rs` (Guest stack 160 КБ Win / 128 КБ остальные), `wire_layout_tests.rs` (1301, golden bytes), `fieldless_enum_goldens.rs`.

**Гостевая сторона** (`api/src/wire/wire_guest.rs`, `generated/wire_guest_generated.rs`): импорты named `Owner::method#hash`, `host_import!`, `Keep`/`kept` арена заимствований, `StaticStrings`, `Runtime`, group state (32 machine word, бюджет 256 МиБ, eviction allocator), `Handlers`, `run(id)` с panic hook, спец-id INIT/RELEASE/CALLS, `REFUSED` + текст; 868 ветвей dispatch; prepared slots `prepare_can_equip/ask_can_equip/release_can_equip`. Точки входа: `horizon_layout()`, `horizon_in(len)`, `horizon_hook(id)` (упаковка `(pointer<<32)|len`).

## 4. Текст (`text/mod.rs`, 1321 строка)

`Text {content,style,children,metadata}` (`#[non_exhaustive]`), `TextContent::{Literal,Translatable,Keybind,Selector,Score,Nbt,Object}`, `TextProfile` с лимитами PLAYER_NAME (≤16, U+0021..7E), `TextClick::{OpenUrl,ChangePage,SuggestCommand,RunCommand,CopyToClipboard,ShowDialog,Custom}` — **`OpenFile` намеренно отсутствует**. `MAX_TEXT_DEPTH=512`, `validate()` проверяет глубину и payload. Плоский transport: `TextForm {nodes: Vec<TextNode>}` с parent/relation/content/style/metadata; `TextForm::validate` проверяет parent-before-child, bitmask уникальности relation и обязательный HoverText; сборка дерева в обратном порядке.

## 5. Supporting типы верхнего уровня

| Файл | Содержание |
|---|---|
| `runtime.rs` | `ModEntry`, `Mods`, `Installed` (subscribers, poison sets), `Flow::{Continue,Cancel}`, `ListenerScope` |
| `runtime_environment.rs` | `Dist::{Client,DedicatedServer}` (in integrated server = Client) |
| `payload.rs` + `payload/` | `PayloadId/Protocol/Direction/HandlerThread/Declaration`, `PayloadSendError` (11 вариантов), `PayloadHandleError::{Failed,Busy{…}}`, typed `PayloadToken`, `token!` macro, `IPayloadHandler/PayloadWork/IPayloadContext` |
| `testing.rs` + `testing/` | FakeHost, FakeRegistries/Players/Level/Commands/Messages/Journal, `with_dispatch`, `rebuild_parts`, `inherit_mods`, `TestReader` |
| `__private.rs` | game-side адаптеры native/reload/built/game, ingredient parser |
| `strict_math.rs`, `java_math.rs` | fdlibm/JMath identity bits на native/wasm; `java_math` native-only, на WASM `NativeOnly` с диагностикой «use strict_math» |
| `state_predicate.rs`, `sprite_source.rs`, `section_geometry.rs`, `visual_text.rs`, `mismatch_resolution.rs`, `particle_groups.rs`, `loot_callbacks.rs`, `preset_editor.rs`, `instance_directory.rs`, `math_profile.rs` | поддерживающие типы; `SectionGeometry` — 262144 quads / 32 MiB на секцию, 128 MiB в полёте; одна невалидная quad отклоняет все quads рендерера |

**Тесты:** ~72 в `world/`, ~42 в `item/`, ~54 в `wire/`, 7 в `text/`, плюс compile-fail doctests и 31 кейс в `hooks_tests.rs`.
