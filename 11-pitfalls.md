# 11 — Ограничения и подводные камни

## WASM: чего нельзя

| Ограничение | Где |
|---|---|
| `entity_part` (goals/behaviors) — native-only | `vocab/src/parts/entities.rs:151` |
| `add_chunk_generator`, `add_biome_source`, `add_density_function_type` — паникуют в WASM | `api/src/parts/dimensions.rs:91-125` |
| Сервисы (`commands`, `levels`, `messages`, `players`, `profiles`, `runtime_levels`, `client_session`, `render_assets`, `instance_groups`) — «Not on wasm» | `host/services.rs` |
| Path-based методы: `instance_dir`, `world_dir`, `request_world`, client quit | `host/config.rs:79-82,171-172`, `world_request.rs:18`, `screens.rs:96` |
| `java_math` — native-only; на WASM использовать `strict_math` | `vocab/src/java_math.rs:8-67` (`NativeOnly`, diagnostic::on_unimplemented) |
| Гость не должен читать собственную фазу: dispather проверяет доступ сам и возвращает именованный отказ | `world/phase.rs:252-255` |
| Текст: `TextClick::OpenFile` намеренно отсутствует — мод не может создать/round-trip'ить file-open action | `text/mod.rs:137-139` |

**Client requirement:** мод с client-хуком, client-part или обязательным client-bound payload не может быть server-only пакетом — движок откажет установку (`parts/client_requirements.rs`, `__private.rs:127-144`).

## Фазы и доступ

| Фаза | Что доступно |
|---|---|
| `Packages`, `Registration` | ничего из LoadAccess; только `Registrar`/`RegistrationContext` (не Host!) |
| `Config` | только `setting` и `config_files` |
| `Setup` | `setting`, Metadata, ClientSetup, PublishedResources |
| `Reloading` | `setting`, Metadata, PublishedResources |
| `World` | всё |

`PhaseOwner` привязан к `ThreadId` (`WrongThread`). `RegistrationContext` не является Host (compile_fail doctests в `world/phase.rs:581-597`). Если хук требует tag-parts, аResolved-таблицы ещё нет и мир открыт — `MissingResolvedParts`.

## Сторона

- `&dyn Host` — только чтение; `&mut dyn ServerHost` — запись в мир; `&mut dyn ClientHost` — клиент.
- `&dyn Host` нельзя превратить в `ServerHost`/`ClientHost`; client-сервисы недоступны с `ServerHost` (`backend.rs:186-219`).
- `LevelHost` нельзя использовать как `Host`; `LevelSide::Client` не пишет (`world/types.rs:1310-1328`).
- Часть клиентских методов только ставит в очередь на кадр/тик (`play_local_sound`, `set_camera_type`, `apply_screen_blur`, `request_client_quit`).

## Хендлы

- Это не указатели: `EntityRef` = `{epoch,id}`, `PlayerRef` = `{entity,uuid}`, `LevelRef` = `{epoch,dimension,generation}`, `BlockEntityRef` = `{level,pos,generation}`, `MenuRef` = `{player,window,generation}`.
- При смене измерения моб пересоздаётся с новым id — старый хендл stale; vehicle игрока сохраняет id.
- `PlayerRef` равняется по UUID и переживает respawn.
- Отсутствие бэкенда — нормальный ответ: `Option→None`, `bool→false`, `Result→Err(NoBackend)`.
- `BlockEntityRef` при tick-time take сохраняет identity, но данные недоступны; инвалидируется при removal/replacement/reload.

## Отложенные эффекты

- Payload публикуется только после **root commit** transaction (`host/payloads.rs:12,29`, `network.rs:64`).
- `set_changed` на block entity «issues notification» — abort транзакции его **не отменяет** (`host/block_entities.rs:136`). `merge_data/replace_data` откатываются.
- Открытие/выгрузка/удаление уровня и `replay_seek/close` — конец тика; открытие replay-архива и profile resolver — вне игрового потока.
- `/reload`: все `prepare` идут до всех `apply`; ошибка одного listener отбрасывает все pending apply; паника фатальна с атрибуцией мода (`world/reload.rs:338-389`).
- Данные датапака —ATOMарно: кандидат целиком или ничего,trial-encode snapshot до commit.

## Жёсткие лимиты

| Лимит | Значение | Где |
|---|---|---|
| Guest call budget | 30 000 мс | `runtime/lib.rs:5` |
| Wire depth | 32 структурных; 512 Text/Tag | `wire/mod.rs:157`, `text/mod.rs:475` |
| Group budget WASM | 256 МиБ | `wire/mod.rs:90` |
| Prepared slots | 4 096 | `wire/mod.rs:67` |
| Static strings | 4 096 / 256 байт | `wire/mod.rs` |
| Payload/registration | 1 МиБ | `crafting_recipes.rs` |
| Datapack entry / snapshot | 1 МиБ / 64 МиБ / 256 реестров / 65 536 записей | `datapack_registry_set.rs`, `datapack_snapshot.rs` |
| Scheduler | 4 096 задач | `world/scheduler.rs:22` |
| Explosion | 262 144 ячеек / 65 536 позиций | `world/types.rs:623,663` |
| Section geometry | 262 144 quads / 32 МиБ на секцию / 128 МиБ в полёте | `section_geometry.rs:21-24` |
| Instance groups | 16 384 copies/group, 65 536 на мод | `host/services.rs:415-421` |
| World edit | 65 536 columns / 1 048 576 blocks | `host/world_edit.rs:49,63` |
| Chat/output | 256 строк × 4096 байт | `host/services.rs:175` |
| Provider count | `u16::MAX` на узел | `parts/capabilities.rs:46-48` |
| Loading warnings | 16 | `registration_refusal.rs:17` |
| Refusal reason | 4096 UTF-8 байт, по границе символа | `registration_refusal.rs:51-58` |
| Carving mask | 2^24 битов | `core/carving.rs:33-36` |

## Ошибки

- Registration refusal **называет мод**, а не паникует; первый reason побеждает; все декларации мода откатываются чекпоинтом.
- Payload receiving callback при panic отключается **навсегда** для всех соединений (`parts/payloads.rs:84-102`).
- Упавший слушатель хуков «отравляется» только для этого хука до конца сессии (`runtime.rs:72-78`).
- Нереализованный метод на `FakeHost` паникует с именем метода (`generated/mod_api_generated_host.rs:5-6`, `phase.rs:245-250`).
- `dispatch_failures`: изменение thread-local счётчика означает, что guest-вызов/декод ответа завершился неудачей, и предыдущие host-эффекты не считаются принятым ответом.
- В worldgen panic = crash report с именем мода и типа (`density_function.rs:22-27`).

## Совместимость и зрелость

- `api.lock` пуст; ориентир совместимости — коммит `f1bb66f…` и хеш `surface.json` `2569252f…`. Релиз аддитивный, 40 новых id.
- 721 хук указывает engine-таргет в `horizon_client`, 10 — в `mod_api`. Точные ограничения для конкретного хендла проверяйте по полю `wasm` в `surface.json` и по разделу WASM выше.
- Сгенерированные файлы править нельзя: источник — внешний `horizon-mod-api-gen`. `build.rs` лишь подставляет путь.
- В `horizon-core` незавершены: сериализованные кодеки density-графа и часть функций (`density/graph/mod.rs:1-3`), полноценный Blender (`density/world_fields.rs:32-33`), полная генерация рельефа (`noise/mod.rs:5`, `density/mod.rs:3-4`). SDK не является играбельной игрой.
- Числа хуков могут слегка различаться: каталог `surface.json` содержит 775 hook-id, сгенерированный `HOOK_COUNT = 770` (`vocab/generated/mod_api_generated.rs:1951`) — уточняйте по каталогу.
