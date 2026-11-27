# 03 — Жизненный цикл мода

## Минимальный мод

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

`Hooks` определён в `vocab/generated/mod_api_generated.rs:1954-1958`, `HOOK_COUNT = 770` (`:1951`). Все методы имеют пустые реализации по умолчанию — мод реализует только нужные.

## Что делает `#[horizon_mod]`

Макро (`macros/src/lib.rs:116-263`, `:332-342`):

1. разбирает `impl Hooks`;
2. добавляет `subscribed() -> &'static [Option<HookId>]` — список реально переопределённых хуков;
3. добавляет `listeners() -> &'static [Listener]`, где `Listener { hook, priority, receive_cancelled }`;
4. генерирует `pub fn hooks() -> Box<dyn Hooks>`, а под `wasm32` — `#[unsafe(no_mangle)] fn __horizon_mod_hooks()`.

Правила:

- `#[listener(priority = <i32>, receive_cancelled)]` — приоритет по умолчанию 0; моды идут по убыванию приоритета, затем в порядке зависимостей; `receive_cancelled` компилируется **только** на отменяемом хуке (`const _: () = mod_api::cancel_hooks::<Hook>;`).
- Разрешены вложенные `cfg`/`cfg_attr`, которые переносятся на сгенерированные элементы.
- Упавший слушатель «отравляется» только для своего хука до конца сессии (`runtime.rs:72-78`, `poison`/`poisoned`), флаг `disabled` на мод.

## `#[horizon_part]`

Поддерживает 7 трейтов (`macros/src/lib.rs:125-139`): `Hooks`, `BlockPart`, `BlockEntityPart`, `ItemPart`, `MenuPart`, `FluidPart`, `EntityPart`. Генерирует `block_subscribed`, `item_subscribed`, … (`export = false`, без WASM-экспорта).

Особые случаи:

- `BlockPart::explosion_resistance_is_pure` — обычный метод, не хук (`BLOCK_PART_PLAIN`, `:154-162`).
- `EntityPart`: `register_goals`, `register_behaviors`, `spawn_cluster_size`, `is_shearable`, `on_sheared` — не хуки (`:185-220`).
- `#[listener]` на методе part **запрещён** (`:163-171`).
- Макросы/verbatim-элементы внутри `impl` Part не поддерживаются — ошибка с требованием писать методы явно (`:140-150`).

## Фазы загрузки

`ModPhase` (`vocab/src/world/phase.rs:29-43`):

```
Packages → Registration → Setup ⇄ Config → World
                Setup|World → Reloading → (возврат)
```

`PhaseOwner` (`:80-181`) привязан к `ThreadId`; `PhaseError::{WrongThread,Transition}`; `PhaseGuard`/`PhaseScope` восстанавливают фазу даже при unwind. `current_phase()` (`:219-229`) читается из dispatch backend; в тестах fallback `World`, в проде `Packages`.

Матрица `LoadAccess` (`:230-288`):

| Фаза | Разрешено |
|---|---|
| `World` | всё |
| `Setup` | `setting`, либо Metadata, ClientSetup, PublishedResources |
| `Config` | только `setting` и `config_files` |
| `Reloading` | `setting`, Metadata, PublishedResources |
| `Packages`, `Registration` | ничего |

`unprovided(label, operation, LoadAccess)` (`:245-250`) сначала проверяет доступ, затем паникует с именем метода. Комментарий `:252-255`: native caller паникует, а **WASM-диспетчер проверяет доступ до входа и возвращает именованный phase refusal**; гость не должен консультировать своё состояние фазы.

Снимки в `api/src/load_state.rs`: `PACKAGES: OnceLock<Arc<[PackageInfo]>>` (`:25`), `REGISTRATION_DATA: OnceLock<RegistrationData>` (`:97`), thread-local `PHASE` (`:14-18`). Все моды в одной registration pass читают одинаковый снимок (тест `:473-595`).

## Регистрация

`Registrar` — union из **32** authoring-трэйтов (`vocab/generated/parts_modules.rs:83`, источник `parts/unions.rs.in`): ArmPoses, Attributes, BiomeModifiers, BiomeRegions, BlockEntities, Blocks, CapabilityRegistration, CommandArguments, RecipeSerializers, CrashSections, CustomStats, DatapackRegistries, DefaultCapabilities, Dimensions, Effects, Entities, EntityAttributes, EntitySelectors, GeneralTypes, Fluids, GameRules, Items, KeyMappings, Menus, Particles, Payloads, RecipeBooks, RegistrationRefusal, Settings, SpawnPlacements, Structures, Tickets. Сгенерирован из `unions.rs.in` с правилом «одно место — один part каждого вида; дубликат отказан стартапу».

`Hooks::register(&self, r: &mut dyn Registrar, cx: &RegistrationContext)` вызывается один раз. Контекст (`phase.rs:600-696`) — замороженный снимок (`mods`, registry, settings, instance_dir, game_version); он **не является Host** (compile_fail doctests `:581-597`).

Конвейер (`api/src/parts/shared.rs:206-326`):

1. `register_all` создаёт `PartRegistrar` (~40 полей) с `mod_id` первого мода;
2. `ActiveRegistration::enter()` и `REGISTERING_KEYS` на время вызова;
3. для каждого мода в dispatch order — `hooks.register(&mut registrar, &RegistrationContext::new())`;
4. сборка warnings/refusals; при отказе — `rollback()` (чекпоинт из `registration_refusal.rs:28-79`) и запись «mod X refused registration: reason»;
5. `expand_block_entity_parts()`, `refuse_unknown_generators_and_biome_sources()`;
6. `install_registrar` валидирует `RuleSchema`, рецепты, логирует warnings; если `refused` не пуст — `Err(Vec<String>)` без установки; иначе `Installed` + `parts_installation::install`.

Ключи: `registry_keys::Names::request` (`runtime/src/registry_keys.rs:38-84`) выделяет стабильный `u32`-слот, который не меняется при добавлении других ключей; `complete` (`:94-122`) публикует реестр, `resolve` (`:124-142`) собирает ошибки по всем запросившим модам.

Владение namespace: `owned_declaration_id` (`parts/owned_namespaces.rs:4-34`) проверяет, что ID принадлежит моду (включая namespace из манифеста); `RegistrationContext::refuse` (`:80-93`) — первый reason побеждает, обрезка до 4096 UTF-8 байт по границе символа; `warn` (`:95-104`) держит первые 16 сообщений.

## Parts в рантайме

1. **Заморозка.** `Installed` (`parts/shared/registration_state.rs:4-50`) содержит все resolved-таблицы в `OnceLock`. `registration_access.rs:77-119`: `install_parts(mods, schema, dimension_shape)` → `InstalledInput` → `Installed` → `INSTALLED: OnceLock<Installed>`. Повторная установка в проде логирует warning и сохраняет первую таблицу.
2. **Разрешение на мир.** `prepare_parts(block_tags, item_tags, known)` (`shared.rs:404-460`) validating item keys, проверяет неизвестные block/item key, расширяет tag-parts по тегам (`add_tagged`, `:504-543`), дедуплицирует «один part одного вида на объект», сохраняет более ранний по `mod_index`, сортирует по `(mod_index, order)`, строит `hooks: Vec<Option<HookParts>>` длиной `HOOK_COUNT`. Результат — `Rc<Parts>` в потоковой `GAME_PARTS`; каждый `/reload` начинается заново от key-parts.
3. **Dispatch.** `parts(hook, name)` (`shared.rs:317-366`) → `PartsRef::{Shared, Game, Worldgen}`. Fast-path `has_part_hook`/`has_scoped_hook` (`:195-203`) позволяет вообще не трогать таблицы. Если хук требует tag-parts, а таблицы нет и мир открыт — `MissingResolvedParts`.
4. **Worldgen epoch.** `WORLDGEN_PARTS: RwLock<(u64, Option<Arc<Parts>>)>` (`:229-300`); воркеры кэшируют `(generation, Arc<Parts>)`; фича закрепляет таблицу, с которой началась, даже если сервер опубликовал новую на `/reload`.

## Сторона и потоки

- Чтение: `fn …(self, host: &dyn Host)`; серверная запись: `fn …(self, host: &mut dyn ServerHost, …)`; клиент: `fn …(self, host: &mut dyn ClientHost, …)`. Это проверяется компилятором (`backend.rs:163-219`, `client/types.rs:1150-1160` compile_fail).
- Некоторые клиентские операции только ставят в очередь на кадр/тик: `play_local_sound`, `set_camera_type`, `apply_screen_blur`, `request_client_quit`.
- Тяжёлые операции отложены: открытие/выгрузка уровня, `replay_seek/close` — конец тика; открытие replay-архива и profile resolver — вне игрового потока с событийным ответом.
- Хост выдаётся только в хуке; мод не может вызвать его из своего потока.

## Клиентские требования

`client_requirements.rs`: `Installed::client_part(owner)` (`:7-51`) ищет первую client-подписанную part мода; `Payloads::client_bound(owner)` (`:53-69`) — минимальный по имени обязательный канал. `__private.rs:127-144` объединяет три источника (client hook → client part → обязательный payload) в human-readable строку; движок отказывает `side = "server"` пакету, если есть хоть что-то из этого.
