# 11 — Limitations and Pitfalls

## WASM: What You Cannot Do

| Limitation | Where |
|---|---|
| `entity_part` (goals/behaviors) — native-only | `vocab/src/parts/entities.rs:151` |
| `add_chunk_generator`, `add_biome_source`, `add_density_function_type` — panic in WASM | `api/src/parts/dimensions.rs:91-125` |
| Services (`commands`, `levels`, `messages`, `players`, `profiles`, `runtime_levels`, `client_session`, `render_assets`, `instance_groups`) — "Not on wasm" | `host/services.rs` |
| Path-based methods: `instance_dir`, `world_dir`, `request_world`, client quit | `host/config.rs:79-82,171-172`, `world_request.rs:18`, `screens.rs:96` |
| `java_math` — native-only; use `strict_math` on WASM | `vocab/src/java_math.rs:8-67` (`NativeOnly`, diagnostic::on_unimplemented) |
| The guest must not read its own phase: the dispatcher checks access itself and returns a named refusal | `world/phase.rs:252-255` |
| Text: `TextClick::OpenFile` is intentionally absent — a mod cannot create or round-trip a file-open action | `text/mod.rs:137-139` |

**Client requirement:** a mod with a client hook, client part, or required client-bound payload cannot be a server-only package — the engine will refuse installation (`parts/client_requirements.rs`, `__private.rs:127-144`).

## Phases and Access

| Phase | What Is Available |
|---|---|
| `Packages`, `Registration` | nothing from LoadAccess; only `Registrar`/`RegistrationContext` (not Host!) |
| `Config` | only `setting` and `config_files` |
| `Setup` | `setting`, Metadata, ClientSetup, PublishedResources |
| `Reloading` | `setting`, Metadata, PublishedResources |
| `World` | everything |

`PhaseOwner` is bound to a `ThreadId` (`WrongThread`). `RegistrationContext` is not a Host (compile_fail doctests in `world/phase.rs:581-597`). If a hook requires tag parts, the Resolved table does not exist yet, and the world is open — `MissingResolvedParts`.

## Side

- `&dyn Host` — read-only; `&mut dyn ServerHost` — writes to the world; `&mut dyn ClientHost` — client.
- `&dyn Host` cannot be converted into a `ServerHost`/`ClientHost`; client services are not available from `ServerHost` (`backend.rs:186-219`).
- `LevelHost` cannot be used as a `Host`; `LevelSide::Client` does not write (`world/types.rs:1310-1328`).
- Some client methods only enqueue work for a frame/tick (`play_local_sound`, `set_camera_type`, `apply_screen_blur`, `request_client_quit`).

## Handles

- These are not pointers: `EntityRef` = `{epoch,id}`, `PlayerRef` = `{entity,uuid}`, `LevelRef` = `{epoch,dimension,generation}`, `BlockEntityRef` = `{level,pos,generation}`, `MenuRef` = `{player,window,generation}`.
- When changing dimensions, a mob is recreated with a new id — the old handle becomes stale; the player's vehicle keeps its id.
- `PlayerRef` compares by UUID and survives respawn.
- A missing backend is a normal response: `Option→None`, `bool→false`, `Result→Err(NoBackend)`.
- `BlockEntityRef` retains its identity when taken at tick time, but the data is unavailable; it is invalidated on removal/replacement/reload.

## Deferred Effects

- A payload is published only after the **root commit** transaction (`host/payloads.rs:12,29`, `network.rs:64`).
- `set_changed` on a block entity "issues a notification" — aborting the transaction does **not** undo it (`host/block_entities.rs:136`). `merge_data/replace_data` are rolled back.
- Opening/unloading/removing a level and `replay_seek/close` happen at end of tick; opening a replay archive and the profile resolver happen outside the game thread.
- `/reload`: all `prepare` calls run before all `apply` calls; an error in one listener discards all pending applies; a panic is fatal with mod attribution (`world/reload.rs:338-389`).
- Datapack data is atomic: the candidate is applied entirely or not at all; the snapshot is trial-encoded before commit.

## Hard Limits

| Limit | Value | Where |
|---|---|---|
| Guest call budget | 30 000 ms | `runtime/lib.rs:5` |
| Wire depth | 32 structural; 512 Text/Tag | `wire/mod.rs:157`, `text/mod.rs:475` |
| Group budget WASM | 256 MiB | `wire/mod.rs:90` |
| Prepared slots | 4 096 | `wire/mod.rs:67` |
| Static strings | 4 096 / 256 bytes | `wire/mod.rs` |
| Payload/registration | 1 MiB | `crafting_recipes.rs` |
| Datapack entry / snapshot | 1 MiB / 64 MiB / 256 registries / 65 536 entries | `datapack_registry_set.rs`, `datapack_snapshot.rs` |
| Scheduler | 4 096 tasks | `world/scheduler.rs:22` |
| Explosion | 262 144 cells / 65 536 positions | `world/types.rs:623,663` |
| Section geometry | 262 144 quads / 32 MiB per section / 128 MiB in flight | `section_geometry.rs:21-24` |
| Instance groups | 16 384 copies/group, 65 536 per mod | `host/services.rs:415-421` |
| World edit | 65 536 columns / 1 048 576 blocks | `host/world_edit.rs:49,63` |
| Chat/output | 256 lines × 4096 bytes | `host/services.rs:175` |
| Provider count | `u16::MAX` per node | `parts/capabilities.rs:46-48` |
| Loading warnings | 16 | `registration_refusal.rs:17` |
| Refusal reason | 4096 UTF-8 bytes, at a character boundary | `registration_refusal.rs:51-58` |
| Carving mask | 2^24 bits | `core/carving.rs:33-36` |

## Errors

- Registration refusal **names the mod** rather than panicking; the first reason wins; all of the mod's declarations are rolled back by checkpoint.
- A payload receiving callback that panics is disabled **forever** for all connections (`parts/payloads.rs:84-102`).
- A failed hook listener is "poisoned" only for that hook until the end of the session (`runtime.rs:72-78`).
- An unimplemented method on `FakeHost` panics with the method name (`generated/mod_api_generated_host.rs:5-6`, `phase.rs:245-250`).
- `dispatch_failures`: a change to the thread-local counter means the guest call/response decode failed, and previous host effects are not considered an accepted response.
- In worldgen, a panic produces a crash report with the mod name and type (`density_function.rs:22-27`).

## Compatibility and Maturity

- `api.lock` is empty; the compatibility baseline is commit `f1bb66f…` and the `surface.json` hash `2569252f…`. The release is additive, with 40 new ids.
- 721 hooks target the engine in `horizon_client`, 10 in `mod_api`. Check the exact restrictions for a specific handle via the `wasm` field in `surface.json` and the WASM section above.
- Generated files must not be edited: the source is the external `horizon-mod-api-gen`. `build.rs` only substitutes the path.
- In `horizon-core`, the following are unfinished: serialized codecs for the density graph and some functions (`density/graph/mod.rs:1-3`), a full Blender (`density/world_fields.rs:32-33`), and full terrain generation (`noise/mod.rs:5`, `density/mod.rs:3-4`). The SDK is not a playable game.
- Hook counts may differ slightly: the `surface.json` catalog contains 775 hook ids, while the generated `HOOK_COUNT = 770` (`vocab/generated/mod_api_generated.rs:1951`) — verify against the catalog.
