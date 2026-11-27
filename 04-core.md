# 04 — Крейт `horizon-core`

Путь: `$SDK\api\crates\horizon-core` (94 файла, ~31 231 строка). `#![forbid(unsafe_code)]`, std-only, без build-скрипта. 222 теста (8 `#[ignore]`).

**Роль:** не «утилиты», а слой воспроизведения *наблюдаемого поведения* Minecraft Java Edition 26.3 на Rust: от битов NBT и порядка итерации HashMap до округления `Math` и потребления ГПСЧ при параллельных тиках. WASM-совместимость — не через `no_std`, а черезrepresentation-контракты (`Tag::to_network_bytes`, `LevelKey`, fdlibm без host-вызовов).

## Манифест

`Cargo.toml`: `libm = "=0.2.16"` (features `arch`, жёстко — влияет на округление), `serde_json 1.0.151` (`raw_value`, `std`), `serde 1` (`alloc`, `derive`, `std`), `unicode_names2 = "=2.0.0"` (Unicode 16 для SNBT `\н{имя}`). Фича `rng-trace` — потоко-локальный лог вызовов `LegacyRandom` с backtrace.

Корень `src/lib.rs`: 36 публичных модулей, реэкспорт `LevelKey` и `VANILLA_VERSION`, константа `UNKNOWN_LOOT_TABLE = "neoforge:unknown_loot_table"`.

## Карта модулей

### Версии/состояние/перечисления

| Файл | Содержание |
|---|---|
| `version.rs` | Сгенерированные константы 26.3: `VERSION_ID`, `VANILLA_VERSION`, `PROTOCOL_VERSION=777`, `DATA_VERSION=5023`, `RESOURCE_PACK_FORMAT=(97,1)`, `DATA_PACK_FORMAT=(121,0)`, `JAVA_VERSION=25` |
| `release.rs` | Версия Horizon (`HORIZON_VERSION`, `NIGHTLY`, `nightly_label/version`) |
| `game_mode.rs` | `GameMode` (4 режима), `id/from_id`, `name/from_name` |
| `dimension.rs` | `Dimension::{Overworld,Nether,End,Custom(LevelKey)}` |
| `level_key.rs` | Интернированный `LevelKey(&'static str)`, `Box::leak` + `Mutex<HashSet>`, валидация как `Identifier.parse`; пересечение границы с WASM через `String` |
| `level_id.rs` | `valid_level_namespace/path/id` — безопасность путей папок уровней |
| `connection_kind.rs` | `{Fence,Wall,Bars}` |
| `neighbour_update.rs` | `{OutputSignal,Neighbours,Neighbours(Direction)}` |
| `equipment_slot.rs` | 8 слотов, `inventory_slot()/from_inventory_slot()` (36–42 — hotbar 0..9, armour 36..40, offhand 40) |
| `use_animation.rs` | None/Eat/Drink/Block/Bow/Trident/Crossbow/Spyglass/TootHorn/Brush/Bundle/Spear |
| `arm_pose.rs` | `ArmPose`, включая `Custom{slot,both,offhand,angles:[[u32;3];2]}` с IEEE-битами; `two_handed()`, `application_order()` |
| `color.rs` | `hsv_to_argb()` (Java `Mth.hsvToArgb`), `rgb_color_from_tag()` |
| `trading.rs` | `modified_cost_count()` — спрос/спеццена/лимит стака |
| `no_ai.rs` | Глобальный переключатель AI: `FILE/KEY/REFUSAL`, чтение/запись `horizon-extras.txt` |
| `fast_hash.rs` | `FxHasher`, `FxBuild`, `FxHashMap`, `FxHashSet` — Fx-хеш rustc, `finish()` поворачивает на 26 бит |

### Идентификаторы, текст, Java-совместимость

| Файл | Содержание |
|---|---|
| `identifier.rs` | `Identifier(Arc<Data>)`, кэш `hash_code()`, валидация `[a-z0-9_.-]` (+`/` в пути), сортировка **path-first, затем namespace** |
| `text.rs` | `parse_java_integer/long` (JDK 25, BMP-цифры), `parse_java_uuid()` |
| `java_character.rs` | `is_letter_or_digit(u16)`, `digit(u16,radix)` по Unicode 16 / Temurin 25; суррогаты отклоняются; daily-oracle на все 65 536 единиц |
| `character_names.rs` | `code_point_of()` для SNBT `\н{имя}`; 65 исторических имён + range-имена, без aliases |
| `java_number.rs` | `double_to_string`, `float_to_string` (кратчайший round-trip, чётная significand, пороги E-4…E7), `format_fixed` half-up |
| `java_hash_map.rs` | Эмуляция обхода `java.util.HashMap`: `JavaKey`, `JavaHashMap`, fail-fast `Cursor`; list-бины → tree-бины при 8 узлах и таблице ≥64, untreeify при 6 |

### Сериализация

| Файл | Содержание |
|---|---|
| `nbt.rs` | `JavaString(Vec<u16>)` (непарные суррогаты), `Tag` (13 вариантов; Float/Double как биты), `Compound = BTreeMap<JavaString,Tag>`, `NamedTag`, `Limits` (network/tables/saved/templates), `Bounded`, streaming/bounded reader/writer, `compare_nbt` (NbtUtils.compareNbt with true — подмножество, unordered lists), `NETWORK_NBT_QUOTA`; `Tag::get` не аллоцирует ключ (thread-local UTF-16 буфер) |
| `nbt_snbt.rs` | Парсер SNBT: `parse_snbt_argument/utf16`, suggestions, escapes + named escapes, массивы `[B;…]/[L;…]/[I;…]`, суффиксы b/s/l/f/d, uuid |
| `json_nbt.rs` | Итеративные Json↔Nbt (`json_to_tag`, `tag_to_json`); отказ NestedNull/NonFinite/InvalidString; проверка глубины до клонирования |
| `nbt_network_tests.rs` | Точные сетевые байты, heap-квота 2 МиБ, усечения/trailing bytes |

### Математика и геометрия

| Файл | Содержание |
|---|---|
| `jmath.rs` | `java.lang.Math` как в HotSpot: `Platform::{Libm,Windows,Aarch64}`, `sin/cos/tan/exp/log/log10/pow/cbrt/atan2/atan/asin/acos/hypot/round/round_f32`; модуль `exact` (correctly-rounded double-double), `aarch64` (FMA-интринзики JDK) |
| `jmath/fdlibm.rs`, `fdlibm/strict_{trig,exp_pow}.rs` | Порт fdlibm 5.3, строгие sin/cos/tan/exp/pow без host-вызовов (одинаково на native и wasm) |
| `geometry/mod.rs` | `Axis`, `Direction`, `Vec3` (PartialEq по `Double.compare`: NaN равны, `-0 != 0`), `Aabb`, `BlockHit`, `COLLISION_EPSILON`, `java_min/max`, `clamp`, `floor_i32`, `canonical_bits`, `next_up/down`, `clip`, `collided_along_vector` |
| `geometry/trig.rs` | Квантованная таблица синуса на 65 536 записей, `sin/cos/atan2`, `atan2_degrees`, трейт `Mth` |
| `geometry/shape.rs` + `join.rs/face.rs/create.rs` | `VoxelShape`: сетка/cube/box, `join`, `face_shape`, `collide/clip/closest_point`, `ShapeOp` (4-битная таблица истинности) |
| `geometry/movement.rs` | `block_floor_height`, `entity_collision_bounds`, `resolve_step_movement`, `resolve_shape_movement`, candidate step heights |
| `geometry/sweep.rs` | `sweep_intersected_blocks()` — обход блоков по пути бокса |
| `geometry/traversal.rs` | `traverse_blocks()` — обход луча в ванильном порядке |
| `geometry/border.rs` | `BorderGeometry`: центр/размер/абсолютный предел, интерполяция по тикам, `bounds(partial_tick)`, `BorderStatus` |

### Координаты, storage, карвинг

| Файл | Содержание |
|---|---|
| `position.rs` | `BlockPos` 26/12/26, `SectionPos` 22/20/18, `ChunkPos` (x,z); **`section_relative()` (X8 Z4 Y0) и `section_index()` (Y8 Z4 X0) — разные layout’ы** |
| `position/iter.rs` | `BlockBoxIter`, отказ при объёме > `i32::MAX`, порядок по направлению движения |
| `bounding_box.rs` | `BoundingBox` с целочисленными границами |
| `storage.rs` | `PackedStorage`: 64-битные слова, `Slot`, magic-division (точен для `i < 2^14`, дальше деление), `read/write/slot_of/fill/unpack` |
| `paletted.rs` | `PalettedContainer` 26.3: single/list/global палитры, `from_wire/to_wire/pack`, быстрые `get_run/unpack_ids/has`; рост 0→4 (blocks)/1..3 (biomes)→5..8→global, **никогда не сжимается**; `SavedPaletteBudget` общий на папку сохранения |
| `carving.rs`, `carving/ellipsoid.rs` | `CarvingMask` (потолок 2^24), `carve_ellipsoid`, `CarverOutput/CarveError` |

### Случайность

| Файл | Содержание |
|---|---|
| `random.rs` | `RandomSource`, `LegacyRandom` (48 бит, `MULTIPLIER=0x5DEECE66D`, кэш гауссианы сбрасывается при `set_seed`), `XoroshiroRandom` (+ Stafford13 mix, zero-state fallback), `marsaglia_polar`, `consume_count`, `next_int_between`, `triangle` |
| `random/hash.rs` | MD5 RFC 1321 для `seed_from_hash[_utf16]` (битые суррогаты → `?`) |
| `random/positional.rs` | `PositionalRandom`, Legacy/Xoroshiro positional, `java_string_hash`, `position_seed()` (`Mth.getSeed` с i32-overflow) |
| `random/owner.rs` | `EntityRandom/LevelRandom`, typed `fork()/fork_positional()` |
| `random/ordered.rs` | `OrderedDraws`/`Gate`/`LaneDone`: один LEGACY-поток на параллельные lanes; spin 200 → yield 20 мкс → condvar; гауссиана переносится вместе с состоянием |
| `random/worldgen.rs` | `WorldgenSource`, `WorldgenRandom` (счётчик `next_bits`, гауссиана **не** сбрасывается при `setSeed`), `set_decoration_seed/feature/large_feature`, slime chunk; oracle из `client.jar` 26.3 |

### Шум / плотность / биомы

| Файл | Содержание |
|---|---|
| `noise/mod.rs` | `GradientTable` (3 offset’а + permutation 256), 16 градиентов, `wrap()`, smoothstep/lerp |
| `noise/perlin.rs` | `PerlinNoise` (f32 интерполяция, f64 координаты), `SmearedPerlinNoise`, SIMD-friendly `add_four` |
| `noise/simplex.rs` | `SimplexNoise` f32/f64 |
| `noise/normal.rs` | `NormalNoiseBuilder`, `Normalization`, `OctaveInfo`, `create_legacy_fbm` (потребляет RNG в обратном порядке октав, пропущенные октавы тратят ровно 262 вызова) |
| `noise/stack.rs` | `Noise`, `NoiseLayer/NoiseStack/NoiseStackBuilder` |
| `noise/volume.rs` | `DensityVolume` (плоский Z,X,Y layout, i32-wrapping) |
| `density/mod.rs` | `DensitySampler`, `SamplerContext` (worker-owned scratch/caches/planes), `Constant/Gradient/Noise/ShiftedNoiseSampler`, `is_pointwise` |
| `density/graph/mod.rs` | Неизменяемый ациклический граф: `FunctionId/NoiseId/HolderId`, `GraphNode` (23 варианта), `DensityGraph::{insert,bind,bind_seeded,register_*,java_equals,range,...}` |
| `density/graph/compiler.rs`, `seeded.rs` | `DensityCompiler` (INLINE_REFERENCE, cache/slice), `SeededContext` с legacy-веткой для Nether |
| `density/*.rs` | arithmetic, selection, spline, interpolation, interval, rounding, power, slice, surface, cache (ID до 65535), end_islands, beardifier (ядро 13 824 чисел), terrain_noise, world_fields |
| `biome.rs`, `biome/seed_hash.rs` | `obfuscate_seed()` (SHA-256 8 байт), `BiomeZoom::{quart_at_block,corner_jitter,select_corner}` — общий префикс микширования 8 углов, строго `<` и знаковое оборачивание |

### Тики и подготовленные файлы

| Файл | Содержание |
|---|---|
| `ticks/mod.rs` | `TickTypeId`, `TickPriority` (-3..3), `ScheduledTick/SavedTick`, `ChunkTicks`, `LevelTicks::{begin_tick,next_tick,finish_tick,tick}`, `clear_area/copy_area` |
| `ticks/heap.rs` | Массивная куча с поведением JDK `PriorityQueue` |
| `ticks/index.rs` | `DeadlineIndex` с хешем fastutil long-map |
| `ticks/generation.rs` | `ProtoChunkTicks`, `WorldGenTickAccess<C>` |
| `prepared_files.rs` | `horizon-data.bin` v2: `open/find/read/read_head/list/files_under/write`, проверка магии/версии/корня/`horizon-resources.json`/порядка имён/границ; отключается `HORIZON_NO_DATA_FILE`; один opens вместо ~22 000 |

## Платформенные решения

- `jmath::PLATFORM`: aarch64 → Aarch64 (FMA), Windows → Windows (double-double), иначе Libm.
- `storage::MAGIC_BEATS_DIVISION`: магическое умножение только на x86/x86-64.
- WASM не использует host-вызовы для математики: fdlibm линкуется локально.

## Тестирование

222 теста в 51 файле. Крупнейшие: `density/tests.rs` (29), `paletted.rs` (23), `nbt.rs` (16), `density/graph/tests.rs` (13), `jmath.rs` (12), `json_nbt.rs` (9), `prepared_files.rs` (8), `java_hash_map.rs` (7), `ticks/mod.rs` (7). `#[ignore]`: daily biome-oracle, JVM-oracle `java_character`, palindrome/benchmark’ы палитр, positional RNG benchmark.

Oracle-данные: OpenJDK 25.0.4.1 (`java_hash_map`), `client.jar` 26.3 (`worldgen/oracle_tests.rs`), точные сетевые байты (`nbt_network_tests.rs`), все 65 536 UTF-16 единиц (`java_character.rs`), все 65 536 записей синуса (`trig.rs`), 1,3 млн аргументов correctly-rounded trig (`jmath.rs`).

В `src/bin/` лежат 6 parity-зондов (`parity.rs`, `noise_parity.rs`, `density_parity.rs`, `geometry_parity.rs`, `float_log_parity.rs`, `tick_parity.rs`) — не Cargo-бинарники (`autobins = false`), а исходники для внешнего инструментария.

## Что не доделано

Сериализованные кодеки density-графа и часть функций (`density/graph/mod.rs:1-3`), полноценный Blender (`density/world_fields.rs:32-33`), полная генерация рельефа (`noise/mod.rs:5`, `density/mod.rs:3-4`).
