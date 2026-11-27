# 08 — World, items, wire/WASM-ABI, text

Catalog: `$SDK\api\crates\horizon-mod-vocab\src\`. `lib.rs:1-25`: `#![deny(missing_docs)]`, `#![deny(unsafe_code)]`, `extern crate self as mod_api`; the public API is assembled via `include!` from `generated/`.

## 1. `world/` — 49 files, ~11,700 lines

`world/mod.rs:3-60`: most modules are `pub(crate)`; `biome`, `ground`, `mod_chunk_tickets`, `rotation`, `survival` are `#[doc(hidden)] pub`; `snapshots` is public.

### Worldgen interfaces (pure functions, no Host)

All three are invoked in parallel on worldgen workers: `Send + Sync`, immutable, deterministic from seed/position; a panic is a crash attributed to the mod.

- **`BiomeSource`** (`world/biome_source.rs:17`): `possible_biomes() -> Vec<String>` (at least one), `noise_biome(quart:[i32;3], seed:i64) -> u16` (quart = block >> 2; index into the list, out-of-bounds "wraps around"). Must be allocation-free — it is queried for every 4×4×4 cell.
- **`DensityFunctionType`** (`world/density_function.rs:15`): `decode(&str) -> Result<Arc<dyn DensityFunction>, String>`. **`DensityFunction`** (`:28`): `range() -> [f32;2]` (finite, min≤max, ±1e6; the game uses interval arithmetic), `varies_with_y()`, `sample(pos,seed)`, `fill(origin,step,count,seed,out)` (order y→x→z). Panics/NaN/out-of-range values are forbidden.
- **`ChunkGenerator`** (`world/chunk_generator.rs:76`): `build_terrain(&mut dyn ChunkAccess)` + `vanilla_stages()` (surface/carvers/structures/features flags; structures before, surface→carvers after, features at FEATURES). `ChunkAccess` (`:18`) provides metadata/pos/level/seed/min_y/height/state/state_with/set_block; state* should be resolved before the loop.

### Biomes as data

- `biome.rs`: `SpawnEntry`, `BiomeColors` (0xRRGGBB grass/foliage/dry_foliage/water), `BiomeEffects`, `BiomeProperties` (base temperature). Marked `exhaustive`.
- `biome_key.rs:10`: `(slot:u32, generation:u64)`; foreign/stale → `WrongGeneration`.
- `biome_modifier.rs`: 11 vanilla decoration steps; 9 `BiomeModifierOperation` variants (Add/RemoveFeatures/Spawns/SpawnCosts/Carvers, ModifyBiome); `check()` validates namespace/steps/bounds/finiteness/24-bit colors/probabilities; `json()` (`:381`) renders NeoForge-compatible JSON (`neoforge:add_features`, `horizon:modify_biome`, `null` = removal).
- `biome_region.rs:14`: multi-noise region, weight 1..1000 (vanilla 10), sorted by `(mod_id,id)`.

### Dimensions and structures

- `dimension.rs`: `NOISE_GENERATOR`, `BiomeSourceKind::{Fixed,Checkerboard,MultiNoise,End,Points}`, `BiomePoint` (6 climate intervals [-2,2]), `DimensionSettings` (min_y/height/logical_height, generator, biome source, coordinate_scale, ambient_light, gameplay flags, sky/fog/cloud, day_cycle), default Overworld; `LevelDimensionType`.
- `structure_type.rs`: `StructureType` with `find_generation_point(&mut dyn GenerationContext)`, mandatory `load_piece(metadata,tag)` (a saved piece is not regenerated), `after_place`. `StructurePiece` (bounding box, beardifier, post_process, additional save data — the tag is written by the engine). `StructureRandom` mirrors vanilla nextInt/nextLong/nextFloat/nextDouble/nextBoolean. `GenerationContext`/`PieceContext` provide height/column/noise/random/block writes; writes outside `chunk_box` are ignored.
- `structure_template.rs`: `StructureRotation`, `StructureMirror`, `StructureTemplateSnapshot`.

### Snapshots

`world/snapshots.rs` — everything is owned: `PlacementContext`, `LootStack` (signed count/damage, components, enchantments, ordered patches where `None` = removal), `LootContext` (queried_table_id is written after all nested rolls), `LootTool/Entity/Damage/Place/Level`.

### Reload

- `reload.rs`: `ReloadCore<L>` with first/anchor/last boundaries, uniqueness of both name **and object** (`addr_eq`), first-error recording; `prepare_listeners` (`:338`) and `apply_listeners` (`:375`): **all prepare before all apply**, an error discards pending apply, a panic is fatal with attribution; `ReloadApply::new(closure)` turns an FnOnce into an idempotent publish.
- `reload_order.rs`: topological sort with priorities 0 (before vanilla)/1/2 (after), deterministic ties, exact cycle detection.
- `server_reload.rs`: `ServerReloadContext`, `ServerReloadListener::prepare` (without changing live state), `add_listener/add_retained/dependency`, typed `ListenerKey<T>`, `RetainedListeners`.

### Data maps and datapack registries

- `data_maps.rs`: the `DataMap` trait (sealed `DataMapEntry` via a private `Entry`), `typed_entries!` for GameEvent/Item/Block/Fluid/Effect/EntityType/Enchantment/BlockEntityType plus BiomeKey/ProfessionKey. Latest file wins, `#tag`, replace/remove, conditions. Server-only, not synchronized.
- `datapack_registry.rs`: flat field schema (`DatapackFieldKind::{Bool,Int,Float,Text,Identifier,Reference}`), `DatapackRegistrySync::{ServerOnly,Required,Optional}`, `check_schema`, `entry_file` → `data/<entry_ns>/<registry_ns>/<registry_path>/<entry>.json`, `decode_entry` (serde recursion 128).
- `datapack_registry_set.rs`: limits `MAX_DATAPACK_ENTRY_BYTES = 1 MiB`; `DatapackCandidate::build` — only winning files, stripping `neoforge:conditions`, forward references, trial-encode snapshot before commit; atomicity.
- `datapack_snapshot.rs`: `MAX_SNAPSHOT_BYTES = 64 MiB`, `MAX_SNAPSHOT_REGISTRIES = 256`, `MAX_SNAPSHOT_ENTRIES = 65536`; generations, offer/decode, schema check by the client (a Required registry without a schema = disconnect).

### Phases and miscellaneous

`phase.rs` (1094 lines) — `ModPhase`, `PhaseOwner`, `LoadAccess`, `PackageInfo`, `RegistrationData`, `LoadedMods`, `RegistrationContext`, `DataLoadContext`, `LoopContext`, `OwningLoop`, `WorldgenHost`, `OwningWorldgen` (see `03-lifecycle.md` for details).

`types.rs` (1639): `DimensionKey`, game rule keys, `LevelDimensionShape`, `FluidState`, `PortalShape`, `WorldEpoch`, `GlobalPos`, `LevelRef`, `WaterTicket`, `RaidRef`, `ChunkRef`, `ChunkStatus`, `ChunkTicketLevel`, `LightLayer`, `FeatureFlags` (empty = `minecraft:vanilla`), explosions (`ResistanceCells::MAX=262144`, `MAX_POSITIONS=65536`), spawn-family, `ClipHit`, `TickId`, `WorldPhase`, `TriState`, the LevelHost…LevelWriteHost traits.

`mod_chunk_tickets.rs`: `TicketOwner`, `ModTicket`, `TicketSet`, `TicketValidation`, `ControllerTickets` — sees/removes only its own mod's tickets. `survival.rs`: native `can_survive_v2`, `may_place_on_v2`, `can_sustain_plant_v2` (the same tables on the worker and the server thread). `ground.rs`: `GroundProvider` + native hooks. `inside_write.rs`: deferred effects with a fixed `EFFECT_ORDER`, flushed at vanilla steps; a dead entity stops application. `runtime_levels.rs`, `scheduler.rs` (MAX_PENDING_TASKS=4096), `server_console.rs`, `diagnostics.rs`, `tags.rs`, `world_fluid.rs`, `clock_adjustment.rs`, `custom_spawners.rs`, `criteria.rs`, `advancement_progress.rs`, `passage.rs`, `explosion_settings.rs`, `terrain_view.rs`, `startup_progress.rs`.

## 2. `item/` — 32 files, ~5,900 lines

### ItemStack (`item_stack.rs`)

- `Component {id, decode(&Tag), encode(Value)->Tag}`; `Components` — an owned patch (`Compound`), `#[wire(internal_field_layouts)]`.
- `ItemStack {item: ItemKey, count: NonZeroU32, damage: Option<u32>, components: Option<Arc<Components>>}`. An empty slot = `None`. Patches are **copy-on-write**: cloning counts references, the first write copies the buffer; comparison of shared patches is a pointer compare. Limits are checked by **the game at the write boundary**, not by the record.
- Damage: `damage_component()` (`Some(0)` = explicit zero, `None` = inheritance), `set_damage` removes `!minecraft:damage`, `clear_damage` writes a removal, `apply_components` normalizes atomically, `copy_component_from` distinguishes own value/removal and default, `set_components` is a wholesale replacement.
- Errors: `StackError::{Empty,CountOverflow,InvalidDamage,ConflictingDamage}`, `StackWriteError::{Text,Unavailable,UnknownItem,CountExceeded,DamageExceeded,InvalidMaximum,EmptyEngineStack,InvalidComponents,InvalidEffectPayload,StackableDamageable}`.
- NBT: `from_nbt` (unknown id/zero count/malformed damage → None), `to_nbt` (only presence components), `set_display` via `Host::text_to_nbt`, `MAX_LORE_LINES = 256`.

### Capabilities and transactions

- `CapabilityKey<T>` (`item/capability.rs:17`), `BlockSide`, `Capability<T> {handler,owner}`, `checked()` (answer > asked → warn + abort), `is_proxyable`. `ITEMS` = `horizon:items` over `ResourceHandler<ItemResource>`; `LevelRef::capability` (`item/capability.rs:174-223`): `before_game → game → others`.
- `ENERGY`/`ITEM_ENERGY` (`energy_capability.rs`): `EnergyHandler`, `move_energy`, `is_full`, `comparator_signal = 1 + floor(14*amount/capacity)`, ready-made `Empty/Infinite/Voiding/LimitingEnergyHandler`.
- `STORAGE` (`item/storage.rs:191`): a Horizon-specific bulk variant; `ItemStorage` by kinds with 64-bit quantities, `StoragePage` (`MAX_STORAGE_PAGE=256`), `transfer/transfer_matching` (exactly 4 handler calls). The docs honestly note where `ITEMS` is cheaper.
- `Transaction` (`item/transaction.rs:18`) — a 64-bit write token; `TransactionSeal` — a write+close token held only by the opener; `TransactionLifecycle::{None,Open,Closing,RootClosing}`; `run_transaction` (`:163-188`) — RAII commit/abort, nesting, panic → abort.

### Crafting, menus, tooltips

- `crafting.rs`: `Ingredient {HashSet<String> items, order, custom, children, rule, display}`, `Shape::{Compound,Intersection,Difference,CustomDisplay}`, `Recipe`, `RecipeInput`, `RecipeLookupError::{…,NotMatchable}`, `RecipeMatch`.
- `recipe_rule.rs`: 15 dynamic rules (Stonecutting, Smithing Transform/Trim, BannerDuplicate, ShieldDecoration, Transmute, Dye, Imbue, BookCloning, Firework Rocket/Star/StarFade, MapExtending, DecoratedPot, RepairItem); results are computed by `LevelRef::recipe_for`.
- `recipe_book*.rs`: `RecipeBookCategory`, `RecipeBookTypeKey`, `RecipeBookLayout` (Crafting/Furnace/Stonecutter/Smithing, ≤256 slots, validation of geometry/role/overlap).
- `menu.rs`: `MenuClick`, `SwapWith`, `MenuReplace`, `SlotView`, `AnvilUpdate`, `AnvilCraft`, `MenuContainer`. `menu_slot.rs`: `MenuSlotBacking`, `MenuSlotKind`; `MenuSlotPlace::{HeldItem,EntityItems}` — mod slots without a block via capability, auto-close when storage disappears.
- `containers.rs`: `ModBlockEntity` + `ModRevision` (each `DerefMut` increments revision), `ModContainer`, `ModFluidTanks`, `ModEnergyBuffer`.
- `tooltip_appender.rs`: `TooltipPlacement::{BeforeAll,Before,After,AfterAll}` only for 23 vanilla anchors; `item_tooltip.rs`, `tooltip_element.rs`.
- `mod_slots.rs`, `stations.rs`, `enchantments.rs`, `merchant.rs`, `item_attributes.rs`, `types.rs` (ItemKey, MenuKey, EnchantmentKey, ArmorHurt, ItemEnchantments, InteractionResult, ClientMiningPrediction, etc.).

## 3. `wire/` — 17 files, ~10,500 lines. WASM-ABI

- `wire/mod.rs` (1693): little-endian, self-delimiting. `u32` length before elements, `Option` — tag byte, enum — u32 case, record — fields in order. The reader checks lengths/tags/UTF-8/depth, "never panic, never allocate more than the input".
- Protocol constants: `CORE_VERSION=1`, `INIT/RELEASE/HOST_RELEASE/HOST_LOG/CALLS/PREPARE/RELEASE_PREPARED`, `MAX_PREPARED_SLOTS=4096`, `POINTS=0x8000_0000`, `POINT_SUBSCRIPTIONS=0xBFFF_FFFF`, `REFUSED=u32::MAX`, `GROUP_WORDS=32`, `GROUP_BUDGET_BYTES=256 MiB`, `MAX_STATIC_STRINGS=4096`, `MAX_STATIC_STRING_BYTES=256`.
- `MAX_DEPTH: u16 = 32` for structural codecs; Tag/Text use stack-independent codecs and preserve the vanilla depth of 512.
- `Writer` (`:200`) with `limit()` (`:235`), `Reader` (`:520`) with a depth field. The `Wire` trait (`:710`): `layout(&mut Vec<&'static str>) -> u64` (protection against mutual recursion via visiting), `put/put_owned/take`; FNV-like `layout_name/seed/mix` (`:633/647/671`).
- Wrappers: `Record`, `Refused`, `Fields/ReadOnly/FieldSet`, `Append`, `Put`, implementations for Option/Result/Vec/Arc/Box/BTreeMap/HashMap/tuples/Duration.
- `wire/wire_slots.rs`: `Id(pub u64)` = generation<<32 | index; `Slots<T>` — a generational slot map, generation 0 reserved.
- `wire/wire_resources.rs`: `ResourceAccess {intern,store,load,refused}`; `wire_handlers.rs`: the `arc_handler!/handler!` macros — trait objects go through a resource scope, not as state; a list of ~30 traits (Hooks, ReloadApply, StructureType/Piece, Block/Item/Menu/FluidPart, listeners, EnergyHandler, ItemStorage, capability providers, dyn Any).
- `wire/traits/*.import|export` (14 files) — machine-consumed roles for the call-table generator, not value layouts.
- `wire/wire_types.rs` (1823): manual codecs for ~45 types (InsideEffect, StoragePage, FeatureFlags, LoadedMods, RegistrationContext, Identifier, JavaString, ItemStack, ItemPlace, TicketController, Tag, serde_json::Value, BlockPos/Direction/EquipmentSlot/…, attachments, BiomeKey).
- `wire/text_tree.rs` (Wire for Text via TextForm), `tag_tree.rs` (CONTAINERS=512, compound width does not consume stack), `json_tree.rs` (lexical preflight before serde recursion), `depth_tests.rs` (Guest stack 160 KB Win / 128 KB others), `wire_layout_tests.rs` (1301, golden bytes), `fieldless_enum_goldens.rs`.

**Guest side** (`api/src/wire/wire_guest.rs`, `generated/wire_guest_generated.rs`): named imports `Owner::method#hash`, `host_import!`, the `Keep`/`kept` borrow arena, `StaticStrings`, `Runtime`, group state (32 machine words, 256 MiB budget, eviction allocator), `Handlers`, `run(id)` with a panic hook, special ids INIT/RELEASE/CALLS, `REFUSED` + text; 868 dispatch branches; prepared slots `prepare_can_equip/ask_can_equip/release_can_equip`. Entry points: `horizon_layout()`, `horizon_in(len)`, `horizon_hook(id)` (packing `(pointer<<32)|len`).

## 4. Text (`text/mod.rs`, 1321 lines)

`Text {content,style,children,metadata}` (`#[non_exhaustive]`), `TextContent::{Literal,Translatable,Keybind,Selector,Score,Nbt,Object}`, `TextProfile` with PLAYER_NAME limits (≤16, U+0021..7E), `TextClick::{OpenUrl,ChangePage,SuggestCommand,RunCommand,CopyToClipboard,ShowDialog,Custom}` — **`OpenFile` is deliberately absent**. `MAX_TEXT_DEPTH=512`, `validate()` checks depth and payload. Flat transport: `TextForm {nodes: Vec<TextNode>}` with parent/relation/content/style/metadata; `TextForm::validate` checks parent-before-child, relation bitmask uniqueness, and mandatory HoverText; tree assembly is done in reverse order.

## 5. Supporting top-level types

| File | Contents |
|---|---|
| `runtime.rs` | `ModEntry`, `Mods`, `Installed` (subscribers, poison sets), `Flow::{Continue,Cancel}`, `ListenerScope` |
| `runtime_environment.rs` | `Dist::{Client,DedicatedServer}` (in integrated server = Client) |
| `payload.rs` + `payload/` | `PayloadId/Protocol/Direction/HandlerThread/Declaration`, `PayloadSendError` (11 variants), `PayloadHandleError::{Failed,Busy{…}}`, typed `PayloadToken`, `token!` macro, `IPayloadHandler/PayloadWork/IPayloadContext` |
| `testing.rs` + `testing/` | FakeHost, FakeRegistries/Players/Level/Commands/Messages/Journal, `with_dispatch`, `rebuild_parts`, `inherit_mods`, `TestReader` |
| `__private.rs` | game-side native/reload/built/game adapters, ingredient parser |
| `strict_math.rs`, `java_math.rs` | fdlibm/JMath identity bits on native/wasm; `java_math` native-only, on WASM `NativeOnly` with a "use strict_math" diagnostic |
| `state_predicate.rs`, `sprite_source.rs`, `section_geometry.rs`, `visual_text.rs`, `mismatch_resolution.rs`, `particle_groups.rs`, `loot_callbacks.rs`, `preset_editor.rs`, `instance_directory.rs`, `math_profile.rs` | supporting types; `SectionGeometry` — 262144 quads / 32 MiB per section, 128 MiB in flight; one invalid quad rejects all renderer quads |

**Tests:** ~72 in `world/`, ~42 in `item/`, ~54 in `wire/`, 7 in `text/`, plus compile-fail doctests and 31 cases in `hooks_tests.rs`.
