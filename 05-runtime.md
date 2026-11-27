# 05 — The `horizon-mod-runtime` crate

Path: `$SDK\api\crates\horizon-mod-runtime` (17 files, ~5 992 lines).

**Important clarification:** this is **not** a WASM-guest/guest-transport layer. Its own description reads: "Engine-independent storage and registration machinery shared by the game and mod API". The actual WASM entry points are higher up — in `horizon-mod-api/src/wire/wire_guest.rs` and `generated/wire_guest_generated.rs`.

There is only one dependency: `horizon-core`. Feature `test-work-count`. `build = false`.

## Root

`src/lib.rs`:

```rust
pub const MAX_GUEST_CALL_BUDGET_MILLIS: u64 = 30_000;
```

Comment: the longest production guest-call budget (one epoch tick ≈ 1 ms); the payload acceptance deadline must exceed it so that a load call does not exhaust the queue.

Modules: `attachments`, `byte_channel`, `capability_generations`, `dispatch_failures`, `registry_keys`, `block_definitions`, `block_entities`, `subscribers`, `water_tickets`.

## `attachments.rs` (1 856 lines)

Typed native mod data on server holders.

- Allocation-free Java key ordering: `AttachmentKeyView`, `Utf16Units::{Owned,Borrowed}`, comparison of namespace then name in UTF-16; `Borrow<dyn AttachmentKeyView>` for `(JavaString, JavaString)`.
- `AttachmentError::{MissingHolder,TypeMismatch,Decode,Encode,InvalidNamespace,InvalidCopyPolicy,InvalidSyncPolicy,HolderBusy,UnsupportedHolder}`; stable family names.
- `ATTACHMENTS_KEY = "horizon:attachments"`.
- `Holder::{Entity(u32),Player(u128),BlockEntity([i32;3]),Chunk([i32;2]),Level,OriginalPlayer(u64)}` (the last one — only in the clone hook).
- `AttachmentAccess::{Existing,Store}`, `AttachmentValue = Arc<dyn Any + Send + Sync>`, `AttachmentPolicy {copy_on_death, sync}`, `AttachmentForm`, `AttachmentWrite::{Decoded,Default,Set}`.
- `AttachmentHost::attachments`, `AttachmentStore::{holds,decoded,saved,store,discard,queue_sync}` (blanket impl for `AttachmentHost`), `AttachmentCodec<T>`, `AttachmentType<T>`.
- Operations: `get/has/get_existing/with_decoded/set/remove/sync_data/keep`. `get_existing` decodes once and caches; `set` rejects type mismatch; `remove` returns the value and removes undecodable data; `keep` encodes and publishes an `Arc`.
- Storage: `Entry::{Raw,Decoded}`, `ReadCache` with `OnceLock<AttachmentValue>`; multiple Rust types read one raw value; failed decodes are not cached.
- `Attachments`: `BTreeMap` + `raw: Option<Arc<Compound>>` (preserves unknown NBT) + `pending` + registration. `Clone` **detaches** the registration. `from_nbt/to_nbt`, `copy_on_death`, `take_sync_changes`, `apply_sync`.
- Test invariants: values are removed **after releasing the index lock**, defaults/codecs do not run under the lock, queries do not create defaults, sync and OriginalPlayer.

### `attachments/index.rs` (816 lines)

- `AttachmentKey = (JavaString, JavaString)`, `AttachmentRow<H>`, `AttachmentSnapshot<H>` with `slots: FxHashMap<H,usize>` for O(1).
- `AttachmentOwner<H>` — a non-forgeable residency token; `AttachmentChange<T> #[must_use]` defers dropping displaced `Arc`s outside the mutex guard.
- `AttachmentIndex<H>`: COW snapshots via `Arc`, `Arc::make_mut` only if the version is held; registration/unload are explicit operations, never Drop; `static NEXT_GENERATION: AtomicU64` with overflow checking.
- 10 000 unregistered holders produce no work; tokens from another index do not publish.

### `attachments/index_key.rs` (124 lines)

Allocation-free lookup over UTF-8: `Units::{Saved,Named}`, `Lookup`; `Hash for dyn Lookup` packs four `u16`s into a `u64` so that owned keys and borrowed UTF-8 produce one stream. An unpaired surrogate `0xd800` is not equal to U+FFFD.

### `attachments/lifetime.rs`, `observer.rs`, `query.rs`, `resident.rs`

- **lifetime**: a slot on the authoritative object; an empty slot is one pointer; `Clone` always yields an empty slot; `Drop → retire`.
- **observer**: only `Weak<Mutex<AttachmentIndex>>`; the resolver is called outside the lock and may refuse identity.
- **query**: `AttachmentBatch<H>` wraps `Arc<AttachmentSnapshot>`; `iter()` with no locks or clones; `get` is O(1); tests with a custom allocator prove **0 allocations** when traversing 1 000 decoded strings.
- **resident**: `ResidentAttachments {contents, lifetime}`, `Drop → retire`, clones contain only detached data.

## `byte_channel.rs` (911 lines)

- Producers do not wait (`try_send`); there is `reserve`, `reserve_waiting`, `reserve_over_budget`; the consumer blocks.
- Each value is charged for its heap memory (for `Vec`, its capacity) plus `message_overhead<T>()`; control values are outside the quota.
- `Permit<T>`, `Charge`, `OwnedReceipt<T>`, `ReceiveLease<T>` — credit is held until the lease is dropped and survives closure of both ends.
- `channel<T>(capacity)` requires `capacity >= message_overhead::<T>()`; `Receiver::{try_recv,recv,recv_timeout,*_owned}`.
- Closures clear queues and do not run destructors under the lock. Tests: parallel flood is capped at 31 messages, control passes at full budget, `usize` overflow, wake-ups.

## `capability_generations.rs` (105 lines)

`CapabilityGenerations {drawn, floor, chunks}`; `get` — two lookups without allocation; `invalidate` draws a new number; `unload_chunk` shifts `floor`; `draw` with `checked_add`. Guarantee: a position never sees a previous number after a chunk unload.

## `dispatch_failures.rs` (19 lines)

`thread_local! Rc<Cell<u64>>`; `dispatch_failure_counter()` copies the Rc for thread-owned engine state; `record_dispatch_failure()` increments with `wrapping_add(1)`. A changed value means: the guest call or response decoding failed, and **previous host effects are not considered an accepted response**.

## `registry_keys.rs` (375 lines)

- `Requests` combines `Names` for game_rules, blocks, fluids, items, effects, particles, block_entity_types, entity_types, game_events and `declared_fluids`.
- `Names::{entries,slots,identifiers,utf16_slots,world_fluids,order}`; `request` adds `minecraft:` by default; stable slots + a list of requesting mods; `complete` publishes in the historical sorted order; `resolve` collects errors for all mods.
- `ParticleKind::{Vanilla(u32),Custom}`, `resolve_particles`, `TAG_NAMES: LazyLock<RwLock<Names>>`, `tag_slot`.
- `VANILLA_DIMENSIONS` (3 slots) and `EXTRA_DIMENSIONS` via `Box::leak`: a key issued once is valid until exit.
- `Effects`, `resolve_effects`, `resolve_block_entity_types`.

## Other modules

| File | Contents |
|---|---|
| `block_definitions.rs` (152) | `BlockDefinition {properties,states,ordinals,default}`; ≤65 536 states; duplicate/property validation; `Blocks::prepare` atomically publishes names + definition |
| `block_entities.rs` (63) | `MADE: AtomicU64`, `UPDATE_FIELDS: Mutex<BTreeMap<u64,Compound>>`, `WAITING: AtomicUsize` fast path; one-shot client update fields by identity. A plain-data entity crosses the WASM boundary without deferred fields |
| `subscribers.rs` (145) | `Subscription {index,hook,priority,receives_cancelled}`; `Subscribers` stores `words: Box<[u64]>` (bitsets of `mods.div_ceil(64)`); dedup and sorting `(hook, Reverse(priority), index)` once at installation |
| `water_tickets.rs` (265) | Session-only indices of flooded regions; `MAX_CHUNKS = 65 536`; global `LEVELS: Mutex<Vec<Weak<Shared>>>`; `add/remove/contains/clear/remove_owner`; empty levels do not allocate, querying/farmland tick does not call mod code |

## Guest/host boundary rules

Runtime types are marked `// no wire:` (for example `attachments.rs:91-92,137,152,…`) and cross the boundary only as `JavaString` keys, NBT/Compound and registered codecs. Budgets and failure-generation protect synchronous dispatch from memory exhaustion and false acceptance of host effects.
