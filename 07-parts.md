# 07 — Registration, parts, capabilities, payload, recipes

Catalog: `$SDK\api\crates\horizon-mod-vocab\src\parts\` (the authoring side is in `$SDK\api\crates\horizon-mod-api\src\parts\`). Generated module list: `vocab/generated/parts_modules.rs:1-76`, `api/generated/parts_registration_modules.rs:1-57`.

## The `Registrar` union (32 traits)

Source: `vocab/src/parts/unions.rs.in:1-7`, result: `generated/parts_modules.rs:83`. The list:

ArmPoses, Attributes, BiomeModifiers, BiomeRegions, BlockEntities, Blocks, CapabilityRegistration, CommandArguments, RecipeSerializers, CrashSections, CustomStats, DatapackRegistries, DefaultCapabilities, Dimensions, Effects, Entities, EntityAttributes, EntitySelectors, GeneralTypes, Fluids, GameRules, Items, KeyMappings, Menus, Particles, Payloads, RecipeBooks, RegistrationRefusal, Settings, SpawnPlacements, Structures, Tickets.

The `CapabilityProviders` union (`unions.rs.in:8-13`, `parts_modules.rs:89`): Blocks, Capabilities, DefaultCapabilities, Entities, Items.

## `parts` module taxonomy

### Attaching parts and scoped dispatch

| Module | Purpose |
|---|---|
| `shared.rs` (686) | `Parts`/`HookParts` tables, tag resolution, thread tables, worldgen publication, lookup, `Installed: OnceLock` |
| `blocks.rs` | `block_part`, `block_part_tag`, routing by `BlockKey`, pure flag for explosion resistance |
| `block_entities.rs` | block entity types, their part, state, transform for structure placement, capability providers |
| `items.rs` | `item_part`, `item_part_tag`, tooltip appenders, `ItemPlace` providers, `ItemKeyError`, prepare equip parts |
| `entities.rs` | `entity_part` (native-only), goals on every `Mob` construction, entity capabilities, lookup with a warning outside the game thread |
| `entity_types.rs` | general entity types: limits/categories/policies |
| `fluids.rs` | `fluid_key`, `declare_fluid`, `declare_world_fluid` (creates `flowing_<path>`), `fluid_part` |
| `effects.rs` | `effect_key`, `resolved_effects` |
| `particles.rs` | `particle_key` |
| `menus.rs` | `menu_part`, `menu_recipe_book`, `menu_listens` |

### Data declarations

`attributes` (declare_attribute, widen_attribute_bounds), `entity_attributes`, `spawn_placements`, `biome_modifiers` (emulation of `data/<ns>/neoforge/biome_modifier/*.json`), `biome_regions`, `dimensions` (register_dimension/chunk_generator/biome_source/density_function_type — the last three panic in WASM), `datapack_registries` (flat field schema), `structures`, `tickets`, `game_rules` (bool/int), `custom_stats`, `key_mappings`, `settings`, `command_arguments`, `entity_selectors` (banning vanilla p/a/r/s/e/n), `crash_sections`, `arm_poses`, `owned_namespaces`, `energy.rs` (empty; energy lives in `item/energy_capability.rs`).

### Capabilities / payload / recipes

`capabilities.rs`, `capability_registration.rs`, `default_capabilities.rs`, `payloads.rs`, `client_requirements.rs`, `crafting_recipes.rs`, `recipe_serializers.rs`, `recipe_books.rs`.

### Infrastructure

`registration_access.rs` (the cold-registration boundary), `registration_refusal.rs` (refuse/warning transport, `MAX_LOADING_WARNINGS = 16`), `shared/registration_state.rs` (`Installed`), `unions.rs.in`, `installation_tokens/` (46 files — "cold" constructors and validators for opaque tokens), `api/src/parts/registration_*_tests.rs` (13 test files).

## Keys and installation tokens

Internal keys are opaque `u32` slots: `BlockKey`, `ItemKey`, `FluidKey`, `EffectKey`, `ParticleKey`, `BoolGameRuleKey`, `IntGameRuleKey`, `BlockEntityTypeKey`, `EntityTypeKey`, `DimensionKey`, `TicketController`, `CustomArmPose`, `RecipeBookTypeKey`. Cold constructors/validators live in `parts/installation_tokens/*.rs` (`block_key.rs:3-15` and others). `validate_*` checks membership in the current registration/installed epoch.

`Installed` (`shared/registration_state.rs:4-50`) is an immutable snapshot of all declarations and resolved tables in `OnceLock`. Installation identity: `registry_installation_identity()` (`__private/registry_installation.rs:10-23`) returns `(mods_ptr, Option<parts_ptr>)`; while registration is in progress, there is no parts identity yet.

## Refusal and validation

- `owned_declaration_id` (`owned_namespaces.rs:4-34`) — the single place where namespace ownership is checked (including the namespace from the manifest).
- `RegistrationContext::refuse` (`:80-93`) — the first reason wins, truncation to 4096 UTF-8 bytes at a character boundary, all of the mod's declarations are discarded.
- `warn` (`:95-104`) — the first 16 `LoadingMessage`s.
- `own_declaration` (`:38-78`) qualifies references `Block::{block_item,pick_item,wall_block,base_block}` and `Item::{crafting_remainder,block}`.
- Typical refusals: foreign/malformed/duplicate ids, non-finite numbers, two parts with the same `type_name` on one object, wrong side, empty lists, unknown category.
- Load-time refusals: `ResolvePartsError`, `ItemKeyError`, `GeneralEntityRegistrationError`, `AttributeRegistrationError`, `GameRuleError`, `BiomeModifierError` — they name the mod rather than panicking.

## Capabilities system

**Keys:** `CapabilityKey<T>` (block), `ItemCapabilityKey<T>`, `EntityCapabilityKey<T,C>`; values `Capability<T> {handler: Box<T>, owner: Option<&'static str>}`.

**Providers:**

- `BlockCapabilityProvider<T>` (`block_entities.rs:2-19`) — `&mut dyn ServerHost` + `BlockSide`;
- `ItemCapabilityProvider<T>` (`items.rs:61-77`) — `&ItemPlace`;
- `EntityCapabilityProvider<T,C>` (`entities.rs:2-19`) — `EntityRef` + context.

Erased forms are stored in `providers_of` (`capabilities.rs:86-98`, generated from `capability_providers_generated.rs`), including `OwnProvider` (`:20-32`).

**Table:** `HashMap<&'static str, HashMap<Box<str>, Vec<CapabilityPart<P>>>>` (`capabilities.rs:2`). `CapabilityPart` stores `mod_id`, `mod_index`, `type_name`, `before_game`, `order`, provider. Categories `ProvidedBy::{BlockEntity,Block,Item,Entity}` (`shared.rs:133-143`).

**Ordering:** `before_game: bool` — the provider is asked before the game's answer; all others after. For a block, block entity and block providers are merged: `next_merged` (`capabilities.rs:50-84`), the `u32` cursor stores two 16-bit indices, `MAX_PROVIDERS_AT = u16::MAX`. `ask_providers` (`:122-155`) uses "first to answer wins": `Answer::{Mod(Capability{owner}), Game, Nobody}`. Disabled mods are skipped via `mod_index_on`.

**Registration:** `r.block_capability[_before_game]`, `block_entity_capability`, `item_capability`, `entity_capability`. Example from the docs:

```rust
r.block_capability(&ITEMS, &bin, |_, _, _, _| Some(Box::new(Voids)))
```

The block may change between provider selection and invocation — recheck `at.level.block(host, at.pos) != block → None` (`blocks.rs:119-127`).

**Metadata:** `block_capability_names/proxyable/proxyable_names(host)`, `set_capability_proxyable` (repeating the same label is allowed, a contradiction is a refusal).

**Default capabilities** (`default_capabilities.rs`): `block_container`, `block_fluids`, `block_energy`, `item_container` — declarations of built-in providers; vanilla blocks must use `block_capability`.

## Payload system

`parts/payloads.rs` (290 lines) — a load-owned raw registry.

- `Registered` — owner, owner_index, server/client handlers, `Arc<AtomicBool>` for `server_panicked`/`client_panicked`.
- `Payloads`: `phases: [HashMap<String,Registered>;2]` (0 = Configuration, 1 = Play), `raw`, `typed`, **`load: u64`** (never 0; tokens from another load are stale).
- `TypedSlot {id, protocol, direction, schema, owner_index}`.
- `PayloadReceiver::enabled()` = the mod is enabled AND the callback did not panic. On panic — `catch_unwind`, a flag, and the callback is **permanently** disabled for all connections.
- `Payloads::declarations()` — normalized single-protocol declarations; `handler(id, protocol, direction)` — Bidirectional does not resolve.
- `check_token` checks `load`, direction, id/protocol/schema, owner. A registration refusal yields `load = 0` → all tokens are stale.
- `validate_client_handlers()` — a dedicated server does not require unused client callbacks, but the client must have them for all non-ToServer declarations.

## Recipes and ingredients

- `crafting_recipes.rs`: `CraftingGrid` (row-major, 1..=3), `CraftingRecipeValue` (opaque Wire, 1 MiB limit), `CraftingRecipeCodec<T>` (encode/decode), `CraftingRecipeKind` (`codec`, `decode(json)` without a `type` field, `write`, `matches`, `assemble` counts 1..=99, `remaining_items`), `CraftingRecipeHandler` (type-erased portable dispatch), `TypedKind<K>`. Registration: `register_recipe_type`, `add_recipe_serializer`.
- `recipe_serializers.rs`: `RecipeSerializer` for read-only types, `ReadOnly<S>` (matches=false, assemble=None), `Raw` (stores the JSON object as a String).
- `recipe_books.rs`: `recipe_book_type(id)` — explicit namespace, ≤256 bytes, ≤1024 books, not `minecraft`, frozen before players load.
- `__private/ingredient_parser.rs` (343 lines): NeoForge ingredients → NBT: `neoforge:compound`, `intersection`, `difference`, `block_tag`, `components` (with `!` removal and `strict`), `custom_display`, custom type via callback; `neoforge:resolved_items`.

## Client requirements

`client_part(owner)` finds the first client-subscribed part of a mod; `client_bound(owner)` — a mandatory payload. `__private.rs:127-144` combines the sources into a string; the engine refuses a server-only packet if there is a client requirement.
