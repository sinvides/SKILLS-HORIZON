# 00 — Horizon SDK overview

## What it is

Horizon SDK is a toolkit for creating mods for **Horizon**, a Rust rewrite of **Minecraft Java Edition 26.3**. A code mod is a Rust crate implementing the `Hooks` trait. The same source is built:

- **natively** (the launcher loads a dynamic library), or
- into **WASM** (`mod.wasm`, the engine's sandbox).

Only the build differs (`#[cfg(target_arch = "wasm32")]`); the API is the same.

The SDK **is not a game**: `horizon-core` is explicitly documented as "this is not a playable game"; some subsystems (density codecs, full worldgen) are under development.

## Scale

| Metric | Value |
|---|---:|
| Crates | 5 (+ proc-macro) |
| Files | 1 668 |
| Lines of code | ≈ 187 600 |
| Hooks | 775 |
| Handles (all `wasm: true`) | 1 814 |
| Types | 1 704 |
| Traits | 224 |
| Functions / macros | 66 / 4 |
| Parts / capabilities / behaviours | 6 / 12 / 2 |
| Unique ids in `surface.json` | 14 969 |

| Crate | Files | Lines | Role |
|---|---:|---:|---|
| `horizon-core` | 94 | 31 231 | Base layer: Java parity, NBT/JSON, RNG, math, geometry, noise/density, ticks, storage |
| `horizon-mod-runtime` | 17 | 5 992 | Storage and registration shared by the engine and API: attachments, channels, generations, subscriptions, registries |
| `horizon-mod-vocab` | 1 410 | 124 099 | API vocabulary: host traits, hooks, parts, world/item/wire, all public types |
| `horizon-mod-api` | 143 | 25 086 | Facade for the mod author: registration, load phases, WASM guest side, profiling |
| `horizon-mod-api-macros` | 4 | 1 168 | Proc macros: `horizon_mod`, `horizon_part`, `Wire`, `PayloadCodec`, `if_installed!` |

## Release

| Field | Value |
|---|---|
| commit | `f1bb66f353cf67f2aa4665293fc75c8d91186fc7` |
| game | 26.3, build date 2026-11-22 |
| package format | 6 |
| toolchain | Rust 1.99.1 (minimum crate version 1.95), edition 2024 |
| content_api | 0.2 |
| surface hash | `2569252f537f461ff976bcb1882a82e4` (previous `2b77287de099c9316278ba7ac4d83590fdb7ef30`) |
| change type | `additive`, 40 new ids, 2 migration notes |

15 release artifacts, ≈974 MB: `api` (4), `engine` (4), `runtime` (4), `api-source`, `build-data`, `surface.json`. Targets: macOS/arm64, Windows x86_64-gnu, Linux x86_64 client/server.

## Architecture (dependency graph)

```
horizon-core ───◀── horizon-mod-runtime ───◀── horizon-mod-vocab ───◀── horizon-mod-api
      ▲                    ▲                         ▲                      ▲
      └────────────────────┴───── horizon-mod-api-macros (proc-macro) ───────┘
```

- `vocab` is compiled as `mod_vocab`, `api` — as `mod_api`; `mod_api` does `pub use mod_vocab::*`.
- `vocab` **does not depend** on `api`: it is the lower layer of contracts. `api` adds concrete registration validation, the phase machine, and the guest ABI.
- `core` and `runtime` have no build script; `vocab` and `api` have identical `build.rs` files that copy pre-generated files from `generated/` into `OUT_DIR`.

## Glossary

| Term | Meaning |
|---|---|
| **Hooks** | A trait with methods for nearly 775 hooks; the mod overrides the ones it needs. `#[horizon_mod]` derives the subscriptions. |
| **hook** | An engine extension point. Contracts: `listen` (observe), `cancel` (cancel), `collect` (append output), `replace` (replace the response). May be scoped — then called only on parts of the attached object. |
| **part** | Code glued to a single block/item/entity/menu/fluid by key or tag. Scoped hooks of parts run after all mod `Hooks`. |
| **host** | The object a mod receives in a hook. `&dyn Host` — read, `&mut dyn ServerHost` — write to the world, `&mut dyn ClientHost` — client. |
| **handle** | A `Copy` token (`EntityRef`, `LevelRef`, `ChunkRef`, `PlayerRef`, …) with epoch/generation; re-resolved on every call. |
| **registrar** | A narrow registration trait (`BlocksRegistrar`, `ItemsRegistrar`, …); `Registrar` is a union of 32 such traits. |
| **capability** | Typed access to data: `ITEMS`, `FLUIDS`, `ENERGY`, `STORAGE`, ENTITY_*/ITEM_* (12 total). Providers: `before_game → game → others`, first to answer wins. |
| **payload** | A custom network packet: raw or typed (`PayloadCodec`), with a frozen `load` generation and tokens. |
| **phase** | `Packages → Registration → Setup ⇄ Config → World`, plus `Reloading`. Bound to a thread; determines access (`LoadAccess`). |
| **epoch / generation** | The "generation" number of a registry/world/chunk; tokens of another generation are rejected. |
| **refusal** | A registration refusal with the mod's name; all of the mod's declarations are rolled back by a checkpoint. |
| **journal / transaction** | A journal of records; `run_transaction` gives commit on `Ok` and abort on `Err`/panic. |
| **service** | A long-lived frame resource (`commands`, `players`, `levels`, `profiles`, `runtime_levels`, `client_session`, …). |
| **wire** | The native ↔ WASM exchange format: little-endian, self-delimiting, layout hashes, resource scope for trait objects. |
| **attachment** | Typed mod data on a server-side holder (entity/player/block entity/chunk/level) with NBT codecs. |

## Key numbers of surface.json

- Hooks by contract: listen 413, cancel 189, collect 115, replace 58.
- By side: server 465, client 213, both 97.
- By scope: block 84, item 41, block_entity 20, menu 3, fluid 1, entity 1.
- By context: registration 43, loop 31, worldgen 6, data_load 4.
- By Host access: `read` 52, `level` 11, the rest without host.
- Hook versions: 1 → 705, 2 → 66, 3 → 3, 4 → 1. Cancellable — 155. "New"/divergent — 62.
- 721 hooks point to the engine target in `horizon_client`, 10 — in `mod_api`.
