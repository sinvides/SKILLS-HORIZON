# 00 — Обзор SDK Horizon

## Что это

Horizon SDK — инструментарий для создания модов к **Horizon**, переписанному на Rust **Minecraft Java Edition 26.3**. Код-мод — это Rust-крейт, реализующий трейт `Hooks`. Один и тот же исходник собирается:

- **нативно** (лаунчер грузит динамическую библиотеку), или
- в **WASM** (`mod.wasm`, песочница движка).

Различается только сборка (`#[cfg(target_arch = "wasm32")]`), API одинаков.

SDK **не является игрой**: `horizon-core` прямо документирован как «this is not a playable game»; часть подсистем (density-кодеки, полноценный worldgen) находится в разработке.

## Масштаб

| Метрика | Значение |
|---|---:|
| Крейтов | 5 (+ proc-macro) |
| Файлов | 1 668 |
| Строк кода | ≈ 187 600 |
| Хуков | 775 |
| Хендлов (все `wasm: true`) | 1 814 |
| Типов | 1 704 |
| Трейтов | 224 |
| Функций / макросов | 66 / 4 |
| Parts / capabilities / behaviours | 6 / 12 / 2 |
| Уникальных id в `surface.json` | 14 969 |

| Крейт | Файлов | Строк | Роль |
|---|---:|---:|---|
| `horizon-core` | 94 | 31 231 | Базовый слой: Java-паритет, NBT/JSON, RNG, математика, геометрия, шум/density, тики, хранилища |
| `horizon-mod-runtime` | 17 | 5 992 | Хранилища и регистрация, общие для движка и API: attachments, каналы, generations, подписки, реестры |
| `horizon-mod-vocab` | 1 410 | 124 099 | Словарь API: host-трейты, хуки, parts, world/item/wire, все публичные типы |
| `horizon-mod-api` | 143 | 25 086 | Фасад для автора мода: registration, фазы загрузки, guest-сторона WASM, профилирование |
| `horizon-mod-api-macros` | 4 | 1 168 | Proc-макросы: `horizon_mod`, `horizon_part`, `Wire`, `PayloadCodec`, `if_installed!` |

## Релиз

| Поле | Значение |
|---|---|
| commit | `f1bb66f353cf67f2aa4665293fc75c8d91186fc7` |
| игра | 26.3, дата сборки 2026-11-22 |
| формат пакета | 6 |
| toolchain | Rust 1.99.1 (минимальная версия крейтов 1.95), edition 2024 |
| content_api | 0.2 |
| surface hash | `2569252f537f461ff976bcb1882a82e4` (предыдущий `2b77287de099c9316278ba7ac4d83590fdb7ef30`) |
| тип изменений | `additive`, 40 новых id, 2 пояснения миграции |

15 артефактов релиза, ≈974 МБ: `api` (4), `engine` (4), `runtime` (4), `api-source`, `build-data`, `surface.json`. Таргеты: macOS/arm64, Windows x86_64-gnu, Linux x86_64 client/server.

## Архитектура (граф зависимостей)

```
horizon-core ───◀── horizon-mod-runtime ───◀── horizon-mod-vocab ───◀── horizon-mod-api
      ▲                    ▲                         ▲                      ▲
      └────────────────────┴───── horizon-mod-api-macros (proc-macro) ───────┘
```

- `vocab` собирается как `mod_vocab`, `api` — как `mod_api`; `mod_api` делает `pub use mod_vocab::*`.
- `vocab` **не зависит** от `api`: он нижний слой контрактов. `api` добавляет конкретную валидацию регистрации, машину фаз и guest-ABI.
- `core` и `runtime` не имеют build-скрипта; `vocab` и `api` имеют одинаковые `build.rs`, которые копируют заранее сгенерированные файлы из `generated/` в `OUT_DIR`.

## Глоссарий

| Термин | Значение |
|---|---|
| **Hooks** | Трейт сmethods почти на 775 хуков; мод переопределяет нужные. `#[horizon_mod]` выводит подписки. |
| **hook** | Точка расширения движка. Контракты: `listen` (наблюдение), `cancel` (отмена), `collect` (дописать output), `replace` (заменить ответ). Может быть scoped — тогда вызывается только parts прикреплённого объекта. |
| **part** | Код, приклеиваемый к одному блоку/предмету/сущности/меню/fluid по ключу или тегу. Scoped-хуки parts идут после всех модовых `Hooks`. |
| **host** | Объект, который мод получает в хуке. `&dyn Host` — чтение, `&mut dyn ServerHost` — запись в мир, `&mut dyn ClientHost` — клиент. |
| **handle** | `Copy`-токен (`EntityRef`, `LevelRef`, `ChunkRef`, `PlayerRef`, …) с epoch/generation; резолвится заново на каждый вызов. |
| **registrar** | Узкий трейт регистрации (`BlocksRegistrar`, `ItemsRegistrar`, …); `Registrar` — union из 32 таких трейтов. |
| **capability** | Типизированный доступ к данным: `ITEMS`, `FLUIDS`, `ENERGY`, `STORAGE`, ENTITY_*/ITEM_* (12 штук). Провайдеры: `before_game → игра → остальные`, побеждает первый ответивший. |
| **payload** | Кастомный сетевой пакет: raw или typed (`PayloadCodec`), с frozen `load`-поколением и токенами. |
| **phase** | `Packages → Registration → Setup ⇄ Config → World`, плюс `Reloading`. Привязана к потоку; определяет доступ (`LoadAccess`). |
| **epoch / generation** | Номер «поколения» реестра/мира/чанка; токены другого поколения отвергаются. |
| **refusal** | ОтказRegistration с именем мода; все декларации мода откатываются чекпоинтом. |
| **journal / transaction** | Журнал записей; `run_transaction` даёт commit при `Ok` и abort при `Err`/panic. |
| **service** | Долгоживущий frame resource (`commands`, `players`, `levels`, `profiles`, `runtime_levels`, `client_session`, …). |
| **wire** | Формат обмена native ↔ WASM: little-endian, self-delimiting, layout-хеши, resource scope для trait objects. |
| **attachment** | Типизированные данные мода на серверном держателе (entity/player/block entity/chunk/level) с NBT-кодеками. |

## Ключевые числаsurface.json

- Хуки по контракту: listen 413, cancel 189, collect 115, replace 58.
- По стороне: server 465, client 213, both 97.
- По scope: block 84, item 41, block_entity 20, menu 3, fluid 1, entity 1.
- По контексту: registration 43, loop 31, worldgen 6, data_load 4.
- По доступу к Host: `read` 52, `level` 11, остальные без host.
- Версии хуков: 1 → 705, 2 → 66, 3 → 3, 4 → 1. Отменяемых — 155. «Новых»/расхождений — 62.
- 721 хук указывает engine-таргет в `horizon_client`, 10 — в `mod_api`.
