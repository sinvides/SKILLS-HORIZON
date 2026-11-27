# 12 — File Index: Path → Purpose

`$SDK = C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk`, `$API = $SDK\api\crates`.

## SDK Root

| Path | Purpose |
|---|---|
| `$SDK\sdk.json` | Release manifest: commit, game 26.3, toolchain, package_format, content_api, assets/hashes, build routes, surface changelog |
| `$SDK\surface.json` | API catalog: 775 hooks, 224 traits, 1 814 handles, 66 functions, 4 macros, 1 704 types, 6 parts, 12 capabilities, 2 behaviours |
| `$SDK\api.lock` | Empty (0 bytes) |
| `$SDK\build` | Build commit (40 bytes) |
| `$SDK\api\Cargo.toml` | Workspace, 5 members, resolver 2 |
| `$SDK\api\Cargo.lock` | Dependency version pinning, format 4 |

## `horizon-core`

| Path | Purpose |
|---|---|
| `src/lib.rs` | Root, 36 modules, re-exports LevelKey/VANILLA_VERSION |
| `src/version.rs`, `release.rs` | MC 26.3 constants and the Horizon version |
| `src/identifier.rs`, `text.rs`, `java_character.rs`, `character_names.rs`, `java_number.rs`, `java_hash_map.rs` | Java-compatible identifiers, numbers, characters, HashMap |
| `src/nbt.rs`, `nbt_snbt.rs`, `json_nbt.rs`, `nbt_network_tests.rs` | NBT/SNBT/JSON codecs and exact network bytes |
| `src/jmath.rs`, `jmath/*` | java.lang.Math, fdlibm, platform-specific versions |
| `src/geometry/mod.rs`, `trig.rs`, `shape.rs` (+`join/face/create`), `movement.rs`, `sweep.rs`, `traversal.rs`, `border.rs` | Geometry, VoxelShape, movement resolution, block/ray traversal, world borders |
| `src/position.rs`, `position/iter.rs`, `bounding_box.rs` | BlockPos/SectionPos/ChunkPos, box iteration |
| `src/storage.rs`, `paletted.rs` | PackedStorage, PalettedContainer, palette budget |
| `src/random.rs`, `random/{hash,positional,owner,ordered,worldgen}.rs`, `random/worldgen/oracle_tests.rs` | Two PRNGs, positional/owner adapters, parallel lanes, oracle from client.jar |
| `src/noise/{mod,perlin,simplex,normal,stack,volume}.rs` | Noise samplers |
| `src/density/{mod,arithmetic,selection,spline,interpolation,interval,rounding,power,slice,surface,cache,end_islands,beardifier,terrain_noise,world_fields}.rs`, `density/graph/*` | Density graph, compiler, samplers |
| `src/biome.rs`, `biome/seed_hash.rs` | BiomeZoom, obfuscate_seed |
| `src/ticks/{mod,heap,index,generation}.rs` | Tick scheduler, JDK heap, deadline index |
| `src/carving.rs`, `carving/ellipsoid.rs` | Carving masks, ellipsoid |
| `src/prepared_files.rs` | Reading `horizon-data.bin` |
| `src/{game_mode,dimension,level_key,level_id,connection_kind,neighbour_update,equipment_slot,use_animation,arm_pose,color,trading,no_ai,fast_hash}.rs` | Enums and utilities |
| `src/bin/{parity,noise_parity,density_parity,geometry_parity,float_log_parity,tick_parity}.rs` | Differential probes against Java |

## `horizon-mod-runtime`

| Path | Purpose |
|---|---|
| `src/lib.rs` | `MAX_GUEST_CALL_BUDGET_MILLIS = 30_000`, module list |
| `src/attachments.rs`, `attachments/{index,index_key,lifetime,observer,query,resident}.rs` | Attachment storage, COW index, lookup, lifetime/observer/query |
| `src/byte_channel.rs` | MPSC channel with a byte budget |
| `src/capability_generations.rs` | Capability cache generations |
| `src/dispatch_failures.rs` | Thread-local fence for guest dispatch |
| `src/registry_keys.rs` | Stable key slots, tags, dimensions, effects |
| `src/block_definitions.rs`, `block_entities.rs` | Block definitions, one-shot client update fields |
| `src/subscribers.rs` | Hook subscriptions, priority, bitsets |
| `src/water_tickets.rs` | Session-only tickets for flooded areas |

## `horizon-mod-vocab` — Root and Generation

| Path | Purpose |
|---|---|
| `src/lib.rs` | `#![deny(missing_docs/unsafe_code)]`, include of generated code |
| `src/host.rs` | include `mod_api_host_areas.rs` |
| `src/parts.rs`, `src/parts/*` | Parts and registration (see below) |
| `src/world/*`, `src/item/*`, `src/wire/*`, `src/text/mod.rs` | See below |
| `src/runtime.rs`, `runtime_environment.rs` | Installed mods, `Flow`, poison sets, `Dist` |
| `src/payload.rs`, `payload/{typed,registrar}.rs` | Payload protocol, tokens, registrar |
| `src/testing.rs`, `testing/*` | FakeHost, fake registries/levels/players/services, `with_dispatch` |
| `src/__private.rs`, `__private/{registry_installation,ingredient_parser}.rs` | Game-side adapters, installation identity, ingredient parser |
| `src/backend.rs`, `game.rs`, `built.rs`, `dispatch_scope.rs`, `attachment_queries.rs` | Engine/API boundary infrastructure |
| `src/strict_math.rs`, `java_math.rs`, `state_predicate.rs`, `sprite_source.rs`, `section_geometry.rs`, `visual_text.rs`, `mismatch_resolution.rs`, `particle_groups.rs`, `loot_callbacks.rs`, `preset_editor.rs`, `instance_directory.rs`, `math_profile.rs`, `hooks_tests.rs` | Supporting types and tests |
| `generated/mod_api_generated.rs` | `Hooks`, `HookId`, `Listener`, `HOOK_COUNT = 770`, hooks |
| `generated/mod_api_generated_host.rs` | Union traits Host/ServerHost/ClientHost/Backends and ~731 handle methods |
| `generated/mod_api_host_areas.rs` | List of 49 areas, prelude, implementation macros |
| `generated/parts_modules.rs` | Union `Registrar` (32), `CapabilityProviders` (5), installation snapshots |
| `generated/wire_generated.rs`, `hook_id_variant_names.rs`, `capability_providers_generated.rs`, `mod_api_exports_*.rs` | Wire dispatch and exports |
| `build.rs` | Copying `generated/` into `OUT_DIR`, path substitution |

### `vocab/src/host/` (49 areas)

`advancements, block_entities, block_states, client_input, client_narrator, client_options, client_render, client_text, client_view, config, data_maps, displays, effects, entities, export, fluids, fluids_energy, item_entities, item_particles, items, keys, levels, living, math, menus, merchants, minecarts, mobs, mod_enchantments, mod_slots, mod_state, network, payload_tokens, payloads, players, raids, recipe_properties, recipes, replay, resources, screens, services, tags, text, world_edit, world_request, boss_bars, commands (in services)`.
Largest by volume: `levels.rs` (1615), `players.rs` (1406), `entities.rs` (1087), `living.rs` (696), `draw.rs` (509), `items.rs` (492), `mobs.rs` (535).

### `vocab/src/parts/`

`shared.rs` (Parts/Installed table), `blocks.rs`, `items.rs`, `entities.rs`, `entity_types.rs`, `fluids.rs`, `effects.rs`, `particles.rs`, `menus.rs`, `block_entities.rs`, `attributes.rs`, `entity_attributes.rs`, `spawn_placements.rs`, `biome_modifiers.rs`, `biome_regions.rs`, `dimensions.rs`, `datapack_registries.rs`, `structures.rs`, `tickets.rs`, `game_rules.rs`, `custom_stats.rs`, `key_mappings.rs`, `settings.rs`, `command_arguments.rs`, `entity_selectors.rs`, `crash_sections.rs`, `arm_poses.rs`, `owned_namespaces.rs`, `energy.rs`, `capabilities.rs`, `capability_registration.rs`, `default_capabilities.rs`, `payloads.rs`, `client_requirements.rs`, `crafting_recipes.rs`, `recipe_serializers.rs`, `recipe_books.rs`, `registration_access.rs`, `registration_refusal.rs`, `shared/registration_state.rs`, `unions.rs.in`, `installation_tokens/` (46 files).

### `vocab/src/world/` (49)

`types.rs`, `phase.rs`, `biome.rs`, `biome_key.rs`, `biome_source.rs`, `biome_modifier.rs`, `biome_region.rs`, `density_function.rs`, `chunk_generator.rs`, `dimension.rs`, `structure_type.rs`, `structure_template.rs`, `terrain_view.rs`, `snapshots.rs`, `reload.rs`, `reload_order.rs`, `server_reload.rs`, `data_maps.rs`, `datapack_registry.rs`, `datapack_registry_set.rs`, `datapack_snapshot.rs`, `mod_chunk_tickets.rs`, `ticket_controller.rs`, `survival.rs`, `ground.rs`, `clock_adjustment.rs`, `custom_spawners.rs`, `criteria.rs`, `inside_write.rs`, `landing_write.rs`, `explosion_settings.rs`, `passage.rs`, `advancement_progress.rs`, `runtime_levels.rs`, `startup_progress.rs`, `server_console.rs`, `tags.rs`, `world_fluid.rs`, `diagnostics.rs`, `chunk_refusal.rs`, `read_error.rs`, `level_write_error.rs`, `package_details.rs`, `rotation.rs`, `scheduler.rs`, `map_decoration_types.rs`, `dimension_transition.rs`, `game_rule_value.rs`, `datapack_registry_fixture_support.rs` + tests.

### `vocab/src/item/` (32)

`item_stack.rs`, `capability.rs`, `capability_cache.rs`, `energy_capability.rs`, `storage.rs`, `item_component_handlers.rs`, `transaction.rs`, `crafting.rs`, `recipe_rule.rs`, `recipe_property_validation.rs`, `recipe_book.rs`, `recipe_book_layout.rs`, `recipe_book_settings.rs`, `recipe_display.rs`, `menu.rs`, `menu_slot.rs`, `menu_slot_place.rs`, `mod_slots.rs`, `stations.rs`, `containers.rs`, `enchantments.rs`, `enchantment_damage.rs`, `tooltip_appender.rs`, `tooltip_element.rs`, `item_tooltip.rs`, `merchant.rs`, `item_attributes.rs`, `item_model_context.rs`, `placement_info.rs`, `types.rs` + tests.

### `vocab/src/wire/` (17)

`mod.rs` (protocol/Writer/Reader/Wire), `wire_types.rs` (manual codecs), `wire_layout_tests.rs`, `fieldless_enum_goldens.rs`, `depth_tests.rs`, `wire_slots.rs`, `wire_handlers.rs`, `wire_resources.rs`, `text_tree.rs`, `tag_tree.rs`, `json_tree.rs`, `traits/*.import|export` + README.

## `horizon-mod-api`

| Path | Purpose |
|---|---|
| `src/lib.rs` | `pub use mod_vocab::*`, minimal mod in docs, phase_tests |
| `src/__private.rs` | initialize/install/install_parts/install_profile_spans/client_requirement |
| `src/load_state.rs` | thread-local PHASE, PACKAGES/REGISTRATION_DATA OnceLock |
| `src/testing.rs` | with_mods, with_recipe_types |
| `src/profiling.rs`, `profiler.rs`, `profiler/firefox.rs` | Public Guard, internal profiler, Firefox profile |
| `src/content/crash.rs` | Crash attribution, dispatch_scope::Backend |
| `src/equip_reads.rs`, `fluid_state.rs` | Fast equipment reads, fluid table |
| `src/parts/*` | 31 authoring traits + shared/capabilities/diagnostics/owned_namespaces/registration_access + 13 registration_*_tests |
| `src/wire/wire_guest.rs`, `wire_resources.rs`, `static_strings.rs`, `prepared.rs` | Guest runtime, resource scope, static strings, prepared slots |
| `generated/*` | 4 generated files (see `01-structure-and-build.md`) |
| `build.rs` | Including `generated/` |

## `horizon-mod-api-macros`

| Path | Purpose |
|---|---|
| `src/lib.rs` | `horizon_mod`, `horizon_part`, `__subscriptions`, `host_area`, `horizon_loop`, `if_installed!`, `replaceable`, `expand` core |
| `src/wire.rs` | derive `Wire` |
| `src/payload.rs` | derive `PayloadCodec` |
| `Cargo.toml` | proc-macro, syn(full, visit, visit-mut) |
