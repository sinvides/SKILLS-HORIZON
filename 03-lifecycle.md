# 03 — Mod lifecycle

## Minimal mod

```rust
use mod_api::{self, Hooks, PlayerLoggedInEvent, ServerHost, Text};

#[derive(Default)]
struct Mod;

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn player_logged_in(&self, host: &mut dyn ServerHost, event: &mut PlayerLoggedInEvent<'_>) {
        let line = format!("greeter says hello, {}!", event.name);
        if let Some(player) = host.player(event.player) {
            let _ = player.tell(host, Text::literal(line));
        }
    }
}
```

`Hooks` is defined in `vocab/generated/mod_api_generated.rs:1954-1958`, `HOOK_COUNT = 770` (`:1951`). All methods have empty default implementations — a mod implements only the ones it needs.

## What `#[horizon_mod]` does

The macro (`macros/src/lib.rs:116-263`, `:332-342`):

1. parses `impl Hooks`;
2. adds `subscribed() -> &'static [Option<HookId>]` — the list of actually overridden hooks;
3. adds `listeners() -> &'static [Listener]`, where `Listener { hook, priority, receive_cancelled }`;
4. generates `pub fn hooks() -> Box<dyn Hooks>`, and under `wasm32` — `#[unsafe(no_mangle)] fn __horizon_mod_hooks()`.

Rules:

- `#[listener(priority = <i32>, receive_cancelled)]` — default priority 0; mods run in descending priority order, then in dependency order; `receive_cancelled` compiles **only** on a cancellable hook (`const _: () = mod_api::cancel_hooks::<Hook>;`).
- Nested `cfg`/`cfg_attr` are allowed and are carried over to the generated items.
- A listener that panics is "poisoned" only for its own hook until the end of the session (`runtime.rs:72-78`, `poison`/`poisoned`), with a `disabled` flag on the mod.

## `#[horizon_part]`

Supports 7 traits (`macros/src/lib.rs:125-139`): `Hooks`, `BlockPart`, `BlockEntityPart`, `ItemPart`, `MenuPart`, `FluidPart`, `EntityPart`. Generates `block_subscribed`, `item_subscribed`, … (`export = false`, no WASM export).

Special cases:

- `BlockPart::explosion_resistance_is_pure` — a regular method, not a hook (`BLOCK_PART_PLAIN`, `:154-162`).
- `EntityPart`: `register_goals`, `register_behaviors`, `spawn_cluster_size`, `is_shearable`, `on_sheared` — not hooks (`:185-220`).
- `#[listener]` on a part method is **forbidden** (`:163-171`).
- Macros/verbatim items inside a Part `impl` are not supported — the error asks for methods to be written explicitly (`:140-150`).

## Load phases

`ModPhase` (`vocab/src/world/phase.rs:29-43`):

```
Packages → Registration → Setup ⇄ Config → World
                Setup|World → Reloading → (return)
```

`PhaseOwner` (`:80-181`) is bound to a `ThreadId`; `PhaseError::{WrongThread,Transition}`; `PhaseGuard`/`PhaseScope` restore the phase even during unwind. `current_phase()` (`:219-229`) reads from the dispatch backend; in tests the fallback is `World`, in production `Packages`.

`LoadAccess` matrix (`:230-288`):

| Phase | Allowed |
|---|---|
| `World` | everything |
| `Setup` | `setting`, or Metadata, ClientSetup, PublishedResources |
| `Config` | only `setting` and `config_files` |
| `Reloading` | `setting`, Metadata, PublishedResources |
| `Packages`, `Registration` | nothing |

`unprovided(label, operation, LoadAccess)` (`:245-250`) first checks access, then panics with the method name. Comment at `:252-255`: the native caller panics, but the **WASM dispatcher checks access before entry and returns a named phase refusal**; the guest must not consult its own phase state.

Snapshots in `api/src/load_state.rs`: `PACKAGES: OnceLock<Arc<[PackageInfo]>>` (`:25`), `REGISTRATION_DATA: OnceLock<RegistrationData>` (`:97`), thread-local `PHASE` (`:14-18`). All mods in one registration pass read the same snapshot (test `:473-595`).

## Registration

`Registrar` is a union of **32** authoring traits (`vocab/generated/parts_modules.rs:83`, source `parts/unions.rs.in`): ArmPoses, Attributes, BiomeModifiers, BiomeRegions, BlockEntities, Blocks, CapabilityRegistration, CommandArguments, RecipeSerializers, CrashSections, CustomStats, DatapackRegistries, DefaultCapabilities, Dimensions, Effects, Entities, EntityAttributes, EntitySelectors, GeneralTypes, Fluids, GameRules, Items, KeyMappings, Menus, Particles, Payloads, RecipeBooks, RegistrationRefusal, Settings, SpawnPlacements, Structures, Tickets. Generated from `unions.rs.in` with the rule "one location — one part of each kind; a duplicate is refused at startup".

`Hooks::register(&self, r: &mut dyn Registrar, cx: &RegistrationContext)` is called once. The context (`phase.rs:600-696`) is a frozen snapshot (`mods`, registry, settings, instance_dir, game_version); it **is not a Host** (compile_fail doctests `:581-597`).

Pipeline (`api/src/parts/shared.rs:206-326`):

1. `register_all` creates a `PartRegistrar` (~40 fields) with the first mod's `mod_id`;
2. `ActiveRegistration::enter()` and `REGISTERING_KEYS` for the duration of the call;
3. for each mod in dispatch order — `hooks.register(&mut registrar, &RegistrationContext::new())`;
4. collect warnings/refusals; on refusal — `rollback()` (checkpoint from `registration_refusal.rs:28-79`) and a log entry "mod X refused registration: reason";
5. `expand_block_entity_parts()`, `refuse_unknown_generators_and_biome_sources()`;
6. `install_registrar` validates `RuleSchema`, recipes, logs warnings; if `refused` is non-empty — `Err(Vec<String>)` without installation; otherwise `Installed` + `parts_installation::install`.

Keys: `registry_keys::Names::request` (`runtime/src/registry_keys.rs:38-84`) allocates a stable `u32` slot that does not change when other keys are added; `complete` (`:94-122`) publishes the registry, `resolve` (`:124-142`) collects errors from all requesting mods.

Namespace ownership: `owned_declaration_id` (`parts/owned_namespaces.rs:4-34`) checks that an ID belongs to the mod (including namespaces from the manifest); `RegistrationContext::refuse` (`:80-93`) — the first reason wins, truncated to 4096 UTF-8 bytes on a character boundary; `warn` (`:95-104`) keeps the first 16 messages.

## Parts at runtime

1. **Freezing.** `Installed` (`parts/shared/registration_state.rs:4-50`) holds all resolved tables in `OnceLock`. `registration_access.rs:77-119`: `install_parts(mods, schema, dimension_shape)` → `InstalledInput` → `Installed` → `INSTALLED: OnceLock<Installed>`. Re-installing in production logs a warning and keeps the first table.
2. **World permission.** `prepare_parts(block_tags, item_tags, known)` (`shared.rs:404-460`) validates item keys, checks for unknown block/item keys, expands tag-parts by tags (`add_tagged`, `:504-543`), deduplicates "one part of one kind per object", keeps the earlier one by `mod_index`, sorts by `(mod_index, order)`, builds `hooks: Vec<Option<HookParts>>` of length `HOOK_COUNT`. The result is `Rc<Parts>` in the thread-local `GAME_PARTS`; each `/reload` starts over from key-parts.
3. **Dispatch.** `parts(hook, name)` (`shared.rs:317-366`) → `PartsRef::{Shared, Game, Worldgen}`. The fast path `has_part_hook`/`has_scoped_hook` (`:195-203`) avoids touching the tables at all. If a hook requires tag-parts but the tables are absent and the world is open — `MissingResolvedParts`.
4. **Worldgen epoch.** `WORLDGEN_PARTS: RwLock<(u64, Option<Arc<Parts>>)>` (`:229-300`); workers cache `(generation, Arc<Parts>)`; a feature pins the table it started with, even if the server published a new one on `/reload`.

## Side and threads

- Reading: `fn …(self, host: &dyn Host)`; server writing: `fn …(self, host: &mut dyn ServerHost, …)`; client: `fn …(self, host: &mut dyn ClientHost, …)`. This is checked by the compiler (`backend.rs:163-219`, `client/types.rs:1150-1160` compile_fail).
- Some client operations only enqueue work for a frame/tick: `play_local_sound`, `set_camera_type`, `apply_screen_blur`, `request_client_quit`.
- Heavy operations are deferred: level open/unload, `replay_seek/close` — to end of tick; opening a replay archive and the profile resolver — off the game thread with an event-based response.
- The host is only provided inside a hook; a mod cannot call it from its own thread.

## Client requirements

`client_requirements.rs`: `Installed::client_part(owner)` (`:7-51`) finds the first client-subscribed part of a mod; `Payloads::client_bound(owner)` (`:53-69`) — the name-minimal required channel. `__private.rs:127-144` combines three sources (client hook → client part → required payload) into a human-readable string; the engine refuses a `side = "server"` package if any of these is present.
