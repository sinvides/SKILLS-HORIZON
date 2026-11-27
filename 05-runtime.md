# 05 — Крейт `horizon-mod-runtime`

Путь: `$SDK\api\crates\horizon-mod-runtime` (17 файлов, ~5 992 строки).

**Важное уточнение:** это **не** WASM-гостевой/guest-transport слой. Само описание: «Engine-independent storage and registration machinery shared by the game and mod API». Реальные WASM-точки входа находятся выше — в `horizon-mod-api/src/wire/wire_guest.rs` и `generated/wire_guest_generated.rs`.

Зависимость только одна: `horizon-core`. Feature `test-work-count`. `build = false`.

## Корень

`src/lib.rs`:

```rust
pub const MAX_GUEST_CALL_BUDGET_MILLIS: u64 = 30_000;
```

Комментарий: самый длинный production-бюджет гостевого вызова (один epoch-тик ≈ 1 мс); дедлайн приёма payload должен превышать его, чтобы load-вызов не исчерпал очередь.

Модули: `attachments`, `byte_channel`, `capability_generations`, `dispatch_failures`, `registry_keys`, `block_definitions`, `block_entities`, `subscribers`, `water_tickets`.

## `attachments.rs` (1 856 строк)

Типизированные нативные данные мода на серверных держателях.

- Java-порядок ключей без аллокации: `AttachmentKeyView`, `Utf16Units::{Owned,Borrowed}`, сравнение namespace затем name в UTF-16; `Borrow<dyn AttachmentKeyView>` для `(JavaString, JavaString)`.
- `AttachmentError::{MissingHolder,TypeMismatch,Decode,Encode,InvalidNamespace,InvalidCopyPolicy,InvalidSyncPolicy,HolderBusy,UnsupportedHolder}`; стабильные имена семейств.
- `ATTACHMENTS_KEY = "horizon:attachments"`.
- `Holder::{Entity(u32),Player(u128),BlockEntity([i32;3]),Chunk([i32;2]),Level,OriginalPlayer(u64)}` (последний — только в clone-хуке).
- `AttachmentAccess::{Existing,Store}`, `AttachmentValue = Arc<dyn Any + Send + Sync>`, `AttachmentPolicy {copy_on_death, sync}`, `AttachmentForm`, `AttachmentWrite::{Decoded,Default,Set}`.
- `AttachmentHost::attachments`, `AttachmentStore::{holds,decoded,saved,store,discard,queue_sync}` (бланкет для `AttachmentHost`), `AttachmentCodec<T>`, `AttachmentType<T>`.
- Операции: `get/has/get_existing/with_decoded/set/remove/sync_data/keep`. `get_existing` декодирует один раз и кэширует; `set` отвергает type mismatch; `remove` возвращает значение и удаляет недекодируемое; `keep` кодирует и публикует `Arc`.
- Запись: `Entry::{Raw,Decoded}`, `ReadCache` с `OnceLock<AttachmentValue>`, несколько Rust-типов читают одно raw-значение; неудачные декоды не кэшируются.
- `Attachments`: `BTreeMap` + `raw: Option<Arc<Compound>>` (сохраняет неизвестный NBT) + `pending` + registration. `Clone` **отсоединяет** регистрацию. `from_nbt/to_nbt`, `copy_on_death`, `take_sync_changes`, `apply_sync`.
- Инварианты тестов: удаление значений **после снятия лока индекса**, дефолты/кодеки не выполняются под локом, query не создаёт default, синхронизация и OriginalPlayer.

### `attachments/index.rs` (816 строк)

- `AttachmentKey = (JavaString, JavaString)`, `AttachmentRow<H>`, `AttachmentSnapshot<H>` с `slots: FxHashMap<H,usize>` для O(1).
- `AttachmentOwner<H>` — non-forgeable токен резидентности; `AttachmentChange<T> #[must_use]` задерживает drop вытесненных `Arc` вне mutex-guard.
- `AttachmentIndex<H>`: COW-снимки через `Arc`, `Arc::make_mut` только если версия удержана; registration/unload — явные операции, never Drop; `static NEXT_GENERATION: AtomicU64` с проверкой переполнения.
- 10 000 незарегистрированных держателей не создают work; токены из другого индекса не публикуют.

### `attachments/index_key.rs` (124)

Allocation-free lookup по UTF-8: `Units::{Saved,Named}`, `Lookup`; `Hash for dyn Lookup` упаковывает 4 `u16` в `u64`, чтобы owned-ключи и заимствованные UTF-8 давали один поток. Непарный суррогат `0xd800` не равен U+FFFD.

### `attachments/lifetime.rs`, `observer.rs`, `query.rs`, `resident.rs`

- **lifetime**: слот на авторитетном объекте; пустой слот — один указатель; `Clone` всегда отдаёт пустой слот; `Drop → retire`.
- **observer**: только `Weak<Mutex<AttachmentIndex>>`; резолвер вызывается вне лока и может отказать в идентичности.
- **query**: `AttachmentBatch<H>` оборачивает `Arc<AttachmentSnapshot>`; `iter()` без локов и клонов; `get` O(1); тесты с кастомным аллокатором доказывают **0 аллокаций** при обходе 1 000 декодированных строк.
- **resident**: `ResidentAttachments {contents, lifetime}`, `Drop → retire`, клоны содержат только отсоединённые данные.

## `byte_channel.rs` (911 строк)

- Производители не ждут (`try_send`), есть `reserve`, `reserve_waiting`, `reserve_over_budget`; потребитель блокируется.
- Каждое значение charge’ит свою heap-память (для `Vec` — capacity) плюс `message_overhead<T>()`; control-значения идут вне квоты.
- `Permit<T>`, `Charge`, `OwnedReceipt<T>`, `ReceiveLease<T>` — кредит удерживается до-drop лизы и переживает закрытие обоих концов.
- `channel<T>(capacity)` требует `capacity >= message_overhead::<T>()`; `Receiver::{try_recv,recv,recv_timeout,*_owned}`.
- Закрытия очищают очереди и не выполняют деструкторы под локом. Тесты: параллельный flood ограничен 31 сообщением, control проходит при полном бюджете, переполнение `usize`, пробуждения.

## `capability_generations.rs` (105)

`CapabilityGenerations {drawn, floor, chunks}`; `get` — два lookup без аллокации; `invalidate` рисует новый номер; `unload_chunk` сдвигает `floor`; `draw` с `checked_add`. Гарантия: позиция никогда не видит прежний номер после выгрузки чанка.

## `dispatch_failures.rs` (19)

`thread_local! Rc<Cell<u64>>`; `dispatch_failure_counter()` копирует Rc для thread-owned состояния движка; `record_dispatch_failure()` инкрементирует `wrapping_add(1)`. Изменённое значение означает: guest-вызов или декодирование ответа завершилось неудачей, и **предыдущие host-эффекты не считаются принятым ответом**.

## `registry_keys.rs` (375)

- `Requests` объединяет `Names` для game_rules, blocks, fluids, items, effects, particles, block_entity_types, entity_types, game_events и `declared_fluids`.
- `Names::{entries,slots,identifiers,utf16_slots,world_fluids,order}`; `request` добавляет `minecraft:` по умолчанию; стабильные слоты + список запросивших модов; `complete` публикует в историческом sorted-порядке; `resolve` собирает ошибки для всех модов.
- `ParticleKind::{Vanilla(u32),Custom}`, `resolve_particles`, `TAG_NAMES: LazyLock<RwLock<Names>>`, `tag_slot`.
- `VANILLA_DIMENSIONS` (3 слота) и `EXTRA_DIMENSIONS` через `Box::leak`: ключ, выданный один раз, валиден до выхода.
- `Effects`, `resolve_effects`, `resolve_block_entity_types`.

## Прочие модули

| Файл | Содержание |
|---|---|
| `block_definitions.rs` (152) | `BlockDefinition {properties,states,ordinals,default}`; ≤65 536 состояний; валидация дубликатов/свойств; `Blocks::prepare`ATOMарно публикует имена+definition |
| `block_entities.rs` (63) | `MADE: AtomicU64`, `UPDATE_FIELDS: Mutex<BTreeMap<u64,Compound>>`, `WAITING: AtomicUsize` быстрый путь; одноразовые client update fields по identity. Plain-data entity пересекает границу WASM без отложенных полей |
| `subscribers.rs` (145) | `Subscription {index,hook,priority,receives_cancelled}`; `Subscribers` хранит `words: Box<[u64]>` (битовые множества `mods.div_ceil(64)`); дедуп и сортировка `(hook, Reverse(priority), index)` один раз при установке |
| `water_tickets.rs` (265) | Session-only индексы залитых областей; `MAX_CHUNKS = 65 536`; global `LEVELS: Mutex<Vec<Weak<Shared>>>`; `add/remove/contains/clear/remove_owner`; пустые уровни не аллоцируют, querying/farmland tick не зовут mod-код |

## Правила границы guest/host

Типы runtime помечены `// no wire:` (например `attachments.rs:91-92,137,152,…`) и пересекают границу только как `JavaString`-ключи, NBT/Compound и зарегистрированные кодки. Бюджеты и failure-generation защищают синхронный dispatch от исчерпания памяти и ложного принятия host-эффектов.
