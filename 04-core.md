# 04 — `horizon-core` crate

Path: `$SDK\api\crates\horizon-core` (94 files, ~31 231 lines). `#![forbid(unsafe_code)]`, std-only, no build script. 222 tests (8 `#[ignore]`).

**Role:** not "utilities", but a layer reproducing the *observable behavior* of Minecraft Java Edition 26.3 in Rust: from NBT bits and HashMap iteration order to `Math` rounding and PRNG consumption during parallel ticks. WASM compatibility is achieved not via `no_std`, but through representation contracts (`Tag::to_network_bytes`, `LevelKey`, fdlibm without host calls).

## Manifest

`Cargo.toml`: `libm = "=0.2.16"` (features `arch`, pinned — affects rounding), `serde_json 1.0.151` (`raw_value`, `std`), `serde 1` (`alloc`, `derive`, `std`), `unicode_names2 = "=2.0.0"` (Unicode 16 for SNBT `\u{name}`). The `rng-trace` feature is a thread-local log of `LegacyRandom` calls with a backtrace.

Root `src/lib.rs`: 36 public modules, re-exports of `LevelKey` and `VANILLA_VERSION`, constant `UNKNOWN_LOOT_TABLE = "neoforge:unknown_loot_table"`.

## Module map

### Versions/state/enums

| File | Contents |
|---|---|
| `version.rs` | Generated constants for 26.3: `VERSION_ID`, `VANILLA_VERSION`, `PROTOCOL_VERSION=777`, `DATA_VERSION=5023`, `RESOURCE_PACK_FORMAT=(97,1)`, `DATA_PACK_FORMAT=(121,0)`, `JAVA_VERSION=25` |
| `release.rs` | Horizon version (`HORIZON_VERSION`, `NIGHTLY`, `nightly_label/version`) |
| `game_mode.rs` | `GameMode` (4 modes), `id/from_id`, `name/from_name` |
| `dimension.rs` | `Dimension::{Overworld,Nether,End,Custom(LevelKey)}` |
| `level_key.rs` | Interned `LevelKey(&'static str)`, `Box::leak` + `Mutex<HashSet>`, validation like `Identifier.parse`; WASM boundary crossing via `String` |
| `level_id.rs` | `valid_level_namespace/path/id` — level folder path safety |
| `connection_kind.rs` | `{Fence,Wall,Bars}` |
| `neighbour_update.rs` | `{OutputSignal,Neighbours,Neighbours(Direction)}` |
| `equipment_slot.rs` | 8 slots, `inventory_slot()/from_inventory_slot()` (36–42 — hotbar 0..9, armour 36..40, offhand 40) |
| `use_animation.rs` | None/Eat/Drink/Block/Bow/Trident/Crossbow/Spyglass/TootHorn/Brush/Bundle/Spear |
| `arm_pose.rs` | `ArmPose`, including `Custom{slot,both,offhand,angles:[[u32;3];2]}` with IEEE bits; `two_handed()`, `application_order()` |
| `color.rs` | `hsv_to_argb()` (Java `Mth.hsvToArgb`), `rgb_color_from_tag()` |
| `trading.rs` | `modified_cost_count()` — demand/special price/stack limit |
| `no_ai.rs` | Global AI switch: `FILE/KEY/REFUSAL`, read/write `horizon-extras.txt` |
| `fast_hash.rs` | `FxHasher`, `FxBuild`, `FxHashMap`, `FxHashSet` — rustc Fx hash, `finish()` rotates by 26 bits |

### Identifiers, text, Java compatibility

| File | Contents |
|---|---|
| `identifier.rs` | `Identifier(Arc<Data>)`, cached `hash_code()`, validation `[a-z0-9_.-]` (+`/` in path), sorting **path-first, then namespace** |
| `text.rs` | `parse_java_integer/long` (JDK 25, BMP digits), `parse_java_uuid()` |
| `java_character.rs` | `is_letter_or_digit(u16)`, `digit(u16,radix)` per Unicode 16 / Temurin 25; surrogates rejected; daily oracle over all 65 536 units |
| `character_names.rs` | `code_point_of()` for SNBT `\u{name}`; 65 historical names + range names, no aliases |
| `java_number.rs` | `double_to_string`, `float_to_string` (shortest round-trip, even significand, E-4…E7 thresholds), `format_fixed` half-up |
| `java_hash_map.rs` | Emulation of `java.util.HashMap` traversal: `JavaKey`, `JavaHashMap`, fail-fast `Cursor`; list bins → tree bins at 8 nodes and a table of ≥64, untreeify at 6 |

### Serialization

| File | Contents |
|---|---|
| `nbt.rs` | `JavaString(Vec<u16>)` (unpaired surrogates), `Tag` (13 variants; Float/Double as bits), `Compound = BTreeMap<JavaString,Tag>`, `NamedTag`, `Limits` (network/tables/saved/templates), `Bounded`, streaming/bounded reader/writer, `compare_nbt` (NbtUtils.compareNbt with true — subset, unordered lists), `NETWORK_NBT_QUOTA`; `Tag::get` does not allocate a key (thread-local UTF-16 buffer) |
| `nbt_snbt.rs` | SNBT parser: `parse_snbt_argument/utf16`, suggestions, escapes + named escapes, arrays `[B;…]/[L;…]/[I;…]`, b/s/l/f/d suffixes, uuid |
| `json_nbt.rs` | Iterative Json↔Nbt (`json_to_tag`, `tag_to_json`); rejects NestedNull/NonFinite/InvalidString; depth check before cloning |
| `nbt_network_tests.rs` | Exact network bytes, 2 MiB heap quota, truncations/trailing bytes |

### Math and geometry

| File | Contents |
|---|---|
| `jmath.rs` | `java.lang.Math` as in HotSpot: `Platform::{Libm,Windows,Aarch64}`, `sin/cos/tan/exp/log/log10/pow/cbrt/atan2/atan/asin/acos/hypot/round/round_f32`; `exact` module (correctly-rounded double-double), `aarch64` (JDK FMA intrinsics) |
| `jmath/fdlibm.rs`, `fdlibm/strict_{trig,exp_pow}.rs` | fdlibm 5.3 port, strict sin/cos/tan/exp/pow without host calls (identical on native and wasm) |
| `geometry/mod.rs` | `Axis`, `Direction`, `Vec3` (PartialEq via `Double.compare`: NaNs are equal, `-0 != 0`), `Aabb`, `BlockHit`, `COLLISION_EPSILON`, `java_min/max`, `clamp`, `floor_i32`, `canonical_bits`, `next_up/down`, `clip`, `collided_along_vector` |
| `geometry/trig.rs` | Quantized sine table with 65 536 entries, `sin/cos/atan2`, `atan2_degrees`, `Mth` trait |
| `geometry/shape.rs` + `join.rs/face.rs/create.rs` | `VoxelShape`: grid/cube/box, `join`, `face_shape`, `collide/clip/closest_point`, `ShapeOp` (4-bit truth table) |
| `geometry/movement.rs` | `block_floor_height`, `entity_collision_bounds`, `resolve_step_movement`, `resolve_shape_movement`, candidate step heights |
| `geometry/sweep.rs` | `sweep_intersected_blocks()` — traversal of blocks along a box's path |
| `geometry/traversal.rs` | `traverse_blocks()` — ray traversal in vanilla order |
| `geometry/border.rs` | `BorderGeometry`: center/size/absolute max, interpolation by ticks, `bounds(partial_tick)`, `BorderStatus` |

### Coordinates, storage, carving

| File | Contents |
|---|---|
| `position.rs` | `BlockPos` 26/12/26, `SectionPos` 22/20/18, `ChunkPos` (x,z); **`section_relative()` (X8 Z4 Y0) and `section_index()` (Y8 Z4 X0) — different layouts** |
| `position/iter.rs` | `BlockBoxIter`, refusal when volume > `i32::MAX`, order by direction of movement |
| `bounding_box.rs` | `BoundingBox` with integer bounds |
| `storage.rs` | `PackedStorage`: 64-bit words, `Slot`, magic division (exact for `i < 2^14`, division beyond that), `read/write/slot_of/fill/unpack` |
| `paletted.rs` | `PalettedContainer` 26.3: single/list/global palettes, `from_wire/to_wire/pack`, fast `get_run/unpack_ids/has`; growth 0→4 (blocks)/1..3 (biomes)→5..8→global, **never shrinks**; `SavedPaletteBudget` shared per save folder |
| `carving.rs`, `carving/ellipsoid.rs` | `CarvingMask` (ceiling 2^24), `carve_ellipsoid`, `CarverOutput/CarveError` |

### Randomness

| File | Contents |
|---|---|
| `random.rs` | `RandomSource`, `LegacyRandom` (48 bits, `MULTIPLIER=0x5DEECE66D`, gaussian cache reset on `set_seed`), `XoroshiroRandom` (+ Stafford13 mix, zero-state fallback), `marsaglia_polar`, `consume_count`, `next_int_between`, `triangle` |
| `random/hash.rs` | MD5 RFC 1321 for `seed_from_hash[_utf16]` (broken surrogates → `?`) |
| `random/positional.rs` | `PositionalRandom`, Legacy/Xoroshiro positional, `java_string_hash`, `position_seed()` (`Mth.getSeed` with i32 overflow) |
| `random/owner.rs` | `EntityRandom/LevelRandom`, typed `fork()/fork_positional()` |
| `random/ordered.rs` | `OrderedDraws`/`Gate`/`LaneDone`: one LEGACY stream across parallel lanes; spin 200 → yield 20 µs → condvar; gaussian carried along with the state |
| `random/worldgen.rs` | `WorldgenSource`, `WorldgenRandom` (`next_bits` counter, gaussian **not** reset on `setSeed`), `set_decoration_seed/feature/large_feature`, slime chunk; oracle from `client.jar` 26.3 |

### Noise / density / biomes

| File | Contents |
|---|---|
| `noise/mod.rs` | `GradientTable` (3 offsets + permutation 256), 16 gradients, `wrap()`, smoothstep/lerp |
| `noise/perlin.rs` | `PerlinNoise` (f32 interpolation, f64 coordinates), `SmearedPerlinNoise`, SIMD-friendly `add_four` |
| `noise/simplex.rs` | `SimplexNoise` f32/f64 |
| `noise/normal.rs` | `NormalNoiseBuilder`, `Normalization`, `OctaveInfo`, `create_legacy_fbm` (consumes RNG in reverse octave order, skipped octaves consume exactly 262 calls) |
| `noise/stack.rs` | `Noise`, `NoiseLayer/NoiseStack/NoiseStackBuilder` |
| `noise/volume.rs` | `DensityVolume` (flat Z,X,Y layout, i32 wrapping) |
| `density/mod.rs` | `DensitySampler`, `SamplerContext` (worker-owned scratch/caches/planes), `Constant/Gradient/Noise/ShiftedNoiseSampler`, `is_pointwise` |
| `density/graph/mod.rs` | Immutable acyclic graph: `FunctionId/NoiseId/HolderId`, `GraphNode` (23 variants), `DensityGraph::{insert,bind,bind_seeded,register_*,java_equals,range,...}` |
| `density/graph/compiler.rs`, `seeded.rs` | `DensityCompiler` (INLINE_REFERENCE, cache/slice), `SeededContext` with a legacy branch for Nether |
| `density/*.rs` | arithmetic, selection, spline, interpolation, interval, rounding, power, slice, surface, cache (IDs up to 65535), end_islands, beardifier (13 824-number kernel), terrain_noise, world_fields |
| `biome.rs`, `biome/seed_hash.rs` | `obfuscate_seed()` (SHA-256 8 bytes), `BiomeZoom::{quart_at_block,corner_jitter,select_corner}` — shared mixing prefix of 8 corners, strict `<` and signed wrapping |

### Ticks and prepared files

| File | Contents |
|---|---|
| `ticks/mod.rs` | `TickTypeId`, `TickPriority` (-3..3), `ScheduledTick/SavedTick`, `ChunkTicks`, `LevelTicks::{begin_tick,next_tick,finish_tick,tick}`, `clear_area/copy_area` |
| `ticks/heap.rs` | Array heap with JDK `PriorityQueue` behavior |
| `ticks/index.rs` | `DeadlineIndex` with fastutil long-map hash |
| `ticks/generation.rs` | `ProtoChunkTicks`, `WorldGenTickAccess<C>` |
| `prepared_files.rs` | `horizon-data.bin` v2: `open/find/read/read_head/list/files_under/write`, checks of magic/version/root/`horizon-resources.json`/name order/bounds; disabled by `HORIZON_NO_DATA_FILE`; one open instead of ~22 000 |

## Platform decisions

- `jmath::PLATFORM`: aarch64 → Aarch64 (FMA), Windows → Windows (double-double), otherwise Libm.
- `storage::MAGIC_BEATS_DIVISION`: magic multiplication only on x86/x86-64.
- WASM does not use host calls for math: fdlibm is linked locally.

## Testing

222 tests in 51 files. Largest: `density/tests.rs` (29), `paletted.rs` (23), `nbt.rs` (16), `density/graph/tests.rs` (13), `jmath.rs` (12), `json_nbt.rs` (9), `prepared_files.rs` (8), `java_hash_map.rs` (7), `ticks/mod.rs` (7). `#[ignore]`: daily biome-oracle, JVM-oracle `java_character`, palette palindromes/benchmarks, positional RNG benchmark.

Oracle data: OpenJDK 25.0.4.1 (`java_hash_map`), `client.jar` 26.3 (`worldgen/oracle_tests.rs`), exact network bytes (`nbt_network_tests.rs`), all 65 536 UTF-16 units (`java_character.rs`), all 65 536 sine entries (`trig.rs`), 1.3 million correctly-rounded trig arguments (`jmath.rs`).

In `src/bin/` there are 6 parity probes (`parity.rs`, `noise_parity.rs`, `density_parity.rs`, `geometry_parity.rs`, `float_log_parity.rs`, `tick_parity.rs`) — not Cargo binaries (`autobins = false`), but sources for external tooling.

## What remains unfinished

Serialized codecs of the density graph and some functions (`density/graph/mod.rs:1-3`), a full Blender (`density/world_fields.rs:32-33`), full terrain generation (`noise/mod.rs:5`, `density/mod.rs:3-4`).
