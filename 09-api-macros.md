# 09 — `horizon-mod-api` (facade) and macros

Path: `$SDK\api\crates\horizon-mod-api` (143 files, ~25,086 lines) and `horizon-mod-api-macros` (4 files, ~1,168 lines).

## Role of the facade

`Cargo.toml:6`: "the mod API: hooks, hosts, handles and parts, for native and WebAssembly mods". `src/lib.rs:1-10` defines the model: a mod is a Rust crate with `Hooks`; one source is built either natively or into `mod.wasm`.

`src/lib.rs:63` — `pub use mod_vocab::*;`. Beyond the vocabulary, `api` provides:

1. concrete authoring logic for registrations (`src/parts/`) on top of `PartRegistrar`;
2. the phase machine and snapshots (`src/load_state.rs`, `src/__private.rs`);
3. the WASM guest side (`src/wire/`).

## Dependencies and features

`serde`, `serde_json` (`raw_value`), `log`, `bytemuck` (simd, derive), `glam` (std), `horizon-mod-vocab`, `horizon-mod-runtime`, `horizon-core`, `horizon-mod-api-macros`. Features: `testing = ["horizon-mod-vocab/testing"]`, `wasm-guest`.

## Proc macros (`horizon-mod-api-macros/src/lib.rs`)

| Macro | Lines | Purpose |
|---|---:|---|
| `PayloadCodec` derive | `:5-16` | `encode/decode/schema`; the schema is a deterministic FNV hash of field names/types (`payload.rs:231-240`), variant tag is var_int; supports `crate`, `bound`, recursive generics |
| `Wire` derive | `:18-27` | `MIN`, `LAYOUT_SEED`, `layout`, `put`, `put_owned`, `take`; struct record/tuple/unit, enum with u32 tag, recursion detected via `layout_name("recursive")`; `#[wire(via=T)]`, `#[wire(crate=…)]`, `internal_field_layouts`; borrowed fields are forbidden except `&'static str` |
| `horizon_mod` | `:332-342` | `expand(..., export=true)` — subscriptions, `hooks()`, wasm exports |
| `horizon_part` | `:344-359` | `expand(..., export=false)` — scoped subscriptions of 7 part traits |
| `__subscriptions` | `:393-398` | hidden variant for internal fixtures |
| `host_area` | `:265-330` | generates host method defaults from `#[access(Level)]`, determines the parent union by trait suffix |
| `horizon_loop` | `:361-391` | marker for a staged loop (checks name and side), listed in `loops.json` |
| `if_installed!` | `:400-438` | one guard: `#[cfg(feature=name)]` on native + feature and `is_loaded` in WASM (absent library traps) |
| `replaceable` | `:440-465` | marker for staged function replacement |

Helpers: `cfg_meta/cfg_attributes` (`:36-65`), `ListenerOptions` (`:67-110`), the `expand` core (`:116-263`).

## Guest WASM (`src/wire/`)

- `wire_guest.rs:15-37` — `host_import!`: on WASM each call is a separate import of the `horizon` module named `Owner::method#hash` (e.g. `DrawContext::size#1c0f499b12e2cfe6`); natively it is a test `host(id,args)`. The hash in the name means the host will reject a mod with a changed call.
- `Guest` (in the generated file) — 230 trait impls (`Host`, `ServerHost`, `ClientHost`, `Backend`, `BackendMut`, `DrawContext`, `LevelHost`, …); each method serializes arguments via `Writer`, calls the import, and decodes the response.
- `Keep`/`kept` (`:58-83`, `:612-630`) — an arena of borrowed returns for the duration of a call.
- `StaticStrings` (`:85-172`) — an id→`&'static str` cache with definition checking and a group budget (`cache_charge = (bytes+32)*8`).
- `Runtime` (`:174-202`) — pending input, replies by depth, Keep, a buffer pool (≤64 buffers of ≤1 MiB).
- **Group state** (`:209-371`): 32 machine words (`GROUP_WORDS`), export `horizon_group_state`; words `WORD_HANDLERS=0`, `WORD_BUDGET=1`, `WORD_EVICTING=2`, `WORD_EVICT=3`; budget 256 MiB; `EvictingAlloc` — the allocator invokes eviction callbacks on OOM and retries the allocation.
- `Handlers` (`:374-398`, `:632-679`) — a table of trait-object handlers shared by members of a wasm group.
- Transport: imports `horizon::host`, `horizon::host_reply` (`:510-557`); native test transport `set_transport` (`:559-610`).
- `run(id)` (`:735-812`): a panic hook sends text to the host; special ids `INIT` → `install_guest_packages`, `RELEASE` → release, `CALLS` → layouts, everything else → `dispatch`; the result is the response length or `REFUSED` + a reason. The generated `hook` is a match on ~868 branches; `register` (id `298834414`) decodes `RegistrationContext`, calls the method, and forwards warnings/refusals back.
- ABI exports: `horizon_layout()` → `*crate::wire::LAYOUT`, `horizon_in(len) -> *mut u8`, `horizon_hook(id) -> u64` (packing `(pointer << 32) | len`) — only under `#[cfg(target_arch = "wasm32")]` (`wire_guest.rs:1112-1132`).
- `wire_resources.rs` — trait-object bridge: `ResourceCodec::{store,load,refused}`, `ScopeToken`, `ScopeLease`, `ResourceScope` with generations, `native_root`; `initialize()` = `resources::ensure_installed()` (`lib.rs:70-72`).
- `static_strings.rs:5-24` — a bounded `HashSet<&'static str>`, `Box::leak` for canonical strings.

## Authoring registrations (`src/parts/`)

31 authoring traits are implemented by a single line `impl Registrar for PartRegistrar {}` (`parts/mod.rs:12`). The list of files is wired not manually but via `include!(OUT_DIR/parts_registration_modules.rs)` (`parts/mod.rs:11`), source: `generated/parts_registration_modules.rs:1-57`.

Key files and impl lines:

| File | What it registers |
|---|---|
| `arm_poses.rs:4` | `register_arm_pose` (namespace, uniqueness, both/offhand) |
| `attributes.rs:4` | `declare_attribute`, `widen_attribute_bounds` |
| `biome_modifiers.rs:115`, `biome_regions.rs:4` | data-path declarations |
| `block_entities.rs:328+` | type key, declare type, attach part/state, capability, expand parts |
| `blocks.rs:18+` | `block_key`, `attach_block_part`, `attach_block_part_tag`, `provide_block_capability` |
| `capability_registration.rs:79` | coverage queries, proxyable, read functions |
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
| `items.rs:1890+` | item_key, attach part/tag, capability, place_provider, tooltip appender (the largest file, 81,785 bytes, mostly tests) |
| `key_mappings.rs:30`, `menus.rs:7`, `recipe_books.rs:4` | mappings, menu recipe book, book type |
| `payloads.rs:152,23` | add_payload/typed/client_handler/raw + declare_payload |
| `registration_refusal.rs:4,27` | refuse/warn + rollback checkpoint |
| `spawn_placements.rs:87`, `structures.rs:69`, `tickets.rs:72` | declarations |

Helpers: `capabilities.rs` (PartRegistrar::capability, `:13-105`), `diagnostics.rs`, `owned_namespaces.rs`, `energy.rs` (tests), `registration_access.rs`, `shared.rs` (PartRegistrar, register_all, install_parts, install_registrar).

13 `registration_*_tests.rs` cover side effects, block metadata, brewing, capabilities, epochs, identity, item model, particles, and value tests.

## State machine and engine gateway

`src/load_state.rs`: thread-local PHASE, `PACKAGES: OnceLock<Arc<[PackageInfo]>>` (`:25`), `REGISTRATION_DATA: OnceLock<RegistrationData>` (`:97`), `install_packages/install_guest_packages` (`:80-95`), `phase_snapshot/set_phase` (`:138-143`), test helpers `with_test_packages/with_test_registration_data`.

`src/__private.rs`: `initialize()` = crash::ensure_installed + wire::initialize (`:27-30`); `install(mods)` (`:35-38`); `install_parts(mods,schema,dimension_shape)` (`:7-14`); `install_profile_spans(provider)` (`:18-22`); `client_requirement(id)` (`:127-144`).

`src/content/crash.rs:121-143`: `dispatch_scope::Backend` receives `unresolved_fluids`, registration, diagnostics, enter/leave, profiler_enabled, current_converted, set_detail/clear_detail/details, current_phase/phase_state, packages, registration_data. Installation is idempotent via `OnceLock<Result<(), &'static str>>`.

`src/equip_reads.rs`: `EquipReadSet/Guard`, `cached_equip_*` — call-scoped fast equipment reads without a host call, `no wire`, process-local.
`src/fluid_state.rs`: `Table` with names/slots/utf16_slots, `MAX_IDS=4096`, `MAX_ID_BYTES=256`.

## Profiling

1. Public (`src/profiling.rs`, native-only): `Guard #[must_use]` (`:9-14`), `guard(name)` (`:16-22`) via `PROVIDER: OnceLock<fn(&'static str)->Option<Box<dyn Any>>>`; `install(provider)` (`:24-26`).
2. Internal (`src/profiler.rs`, 25,336 bytes): `THREADS=64`, `CALLS=4096`, `Record {mod_id,hook,part,nanoseconds}`, `Aggregate` with 64 logarithmic-histogram bins, `Report::summary()` sorts mods by total, `firefox_profile()` encodes Gecko Profile format 37 (≤8 MiB, markers without an invented call tree).

## Tests and fixtures

`src/testing.rs` (44 lines): `with_mods(mods,f)` (`:4-12`) — initialization, controllers, `with_controller_tables` + `with_dispatch`, unwind restores tables; `with_recipe_types(ids,f)` (`:14-44`).

Fixtures — one file per method group (`parts/blocks_fixtures/README.md:1-9`): a new `.rs` is simply added to the directory, the build script picks it up via the include list; **do not edit the shared list**. `generated/shared_fixtures.rs:1-17` (Doubler, FixtureContent, FakeHost, Level, NoHost, Lie, Connector, Gauge, rule_schema, install_parts_fixture, game_thread); `generated/blocks_fixtures.rs:1-50` (50 fragments of routing/tag/game-thread tests). Separately `parts/payloads/tests.rs`, `typed_tests.rs`, `parts/menus/book_tests.rs`.

`lib.rs:101-115` — `mod phase_tests`: a check that common frame services (messages, players, levels, commands) do not read the guest phase.
