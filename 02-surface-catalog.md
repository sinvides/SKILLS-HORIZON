# 02 — Каталог API-поверхности (`surface.json`)

Это главный справочник. 7 034 387 байт, `schema: 2`, хеш `2569252f537f461ff976bcb1882a82e4`. Если нужно знать точную сигнатуру, сторону, контракт или ограничения хука/метода — искать здесь, а не в сгенерированном коде.

## Разделы верхнего уровня

| Раздел | Число | Что содержит |
|---|---:|---|
| `hooks` | 775 | Точки расширения движка |
| `traits` | 224 | Публичные трейты (Host, Backend, area-трейты, registrar’ы, listener’ы) |
| `handles` | 1 814 | Методы хендлов (`LevelRef::…`, `PlayerRef::…`, …); **все `wasm: true`** |
| `functions` | 66 | Свободные функции (`java_math::*`, `strict_math::*`, `block::fluid_util::*`, `profiling::guard`, payload/transaction helpers) |
| `macros` | 4 | `Wire`, `horizon_mod`, `horizon_part`, `if_installed!` |
| `types` | 1 704 | Публичные структуры/перечисления с полями и wire-информацией |
| `parts` | 6 | block, block_entity, entity, fluid, item, menu |
| `capabilities` | 12 | ITEMS, FLUIDS, ENERGY, STORAGE и др. |
| `behaviours` | 2 | `add_to_merging`, `block_entity_templates` |

Уникальных id со всеми вложенными элементами — **14 969**: `type:` 7 783, `hook:` 3 463, `handle:` 1 814, `method:` 1 584, `trait:` 224, `fn:` 66, `capability:` 12, `part:` 6, `macro:` 4, `behaviour:` 2.

## Формат записей

- **`hooks[]`**: `id`, `hash`, `doc`, `engine.target` (например `horizon_client::game::native_hooks::…::native_*` или `mod_api::world::ground::native_alter_ground`), `counterparts` (neoforge/paper/bukkit), `version`, `side`, `contract`, `cancellable`, `scope` (`kind` + `key`), `host` (`read`/`level`), `context` (`registration`/`loop`/`worldgen`/`data_load`), `arguments[]`, `output`, `refs[]`, `fields[]`.
- **`traits[]`**: `id`, `hash`, `doc`, `paths`, `role` (`call`/`implement`/`none`), `side`, `bounds`, `methods[]`, `refs`.
- **`handles[]`**: `id`, `hash`, `doc` (начинается с `Side: …`), `signature` (например `fn set_transient_forced(self, _: &mut dyn ServerHost, _: TicketController, _: u128, _: bool, _: bool) -> bool`), `wasm`, `refs`.
- **`types[]`**: `id`, `hash`, `doc`, `shape`, `paths`, `impls`, `fields_hash`, `kind` (struct/enum/tuple_struct/alias/unit_struct), `wire`, `wire_form`, `constructible`, `non_exhaustive`, `fields[]`, `refs`.
- **`parts[]`**: `id`, `hash`, `doc`, `trait`, `hooks[]`.
- **`capabilities[]`**: `id`, `hash`, `doc`, `kind`, `constant`, `handler`, `context`, `refs`.
- **`behaviours[]`**: `id`, `hash`, `doc`, `version`, `tests[]`.

Пример записи хендла (`handle:ChunkRef::set_transient_forced`): держит чанк runtime-only тикетом на одну операцию; не сохраняется, не попадает в `mod_forced_chunks` и `validate_tickets`, заканчивается при закрытии уровня.

## Таксономия хуков

**Контракты:**

| Контракт | Число | Смысл |
|---|---:|---|
| `listen` | 413 | Уведомление; мод может читать/менять event, но основной результат игры не заменяет |
| `cancel` | 189 | Можно отменить действие (`cancelled: bool`) |
| `collect` | 115 | Мод дописывает в выходной `Vec`/значение (например `updates`, `lines`, `provider`) |
| `replace` | 58 | Мод заменяет ответ (например `path_type`) |

**Стороны:** server 465, client 213, both 97.
**Host-доступ:** 712 без host, `read` 52, `level` 11.
**Контекст:** 691 без special context, registration 43, loop 31, worldgen 6, data_load 4.
**Scope (scoped-хуки, вызывают только parts):** block 84, item 41, block_entity 20, menu 3, fluid 1, entity 1.
**Версии:** 1 — 705, 2 — 66, 3 — 3, 4 — 1. Отменяемых — 155. С пометкой «new hook» / расхождением с upstream — 62.

**Частые префиксы имён:** `player_*` (103), `block_*` (37), `register_*` (35), `entity_*` (33), `screen_*` (31), `living_*` (31), `client_*` (24), `item_*` (23), `render_*` (18), `can_*` (17), `on_*` (17), `is_*` (13), `mob_*`, `menu_*`, `server_*`, `world_*`, `use_*`, `should_*`, `chunk_*`, `fluid_*`, `camera_*`, `loot_*`, `anvil_*`, `furnace_*`, `vehicle_*`, `rail_*`, `recipe_*`, `enchant_*`, `tooltip_*`, `replay_*`.

**Engine target:** 721 `(hook:)horizon_client::game::native_hooks::…`, 10 `mod_api::…` (например worldgen `native_alter_ground`).

** Counterparts:** в основном NeoForge 26.3. 98 хуков честно помечены «none (NeoForge has no such event)», 9 — «Horizon-only», 4 связаны с replay’ами Horizon. Есть Paper/Bukkit-аналоги (`EntityTameEvent`, `PlayerArmorStandManipulateEvent` и др.).

**Doc-ограничения (частотность по документации):** упоминание authoritative-сервера — 65, read-only Host — 45, panics/phase — 33, journal/replay — 29, worker thread — 7, game thread — 5, no Host — 2, wasm — 15.

## Changelog-механизм

`sdk.json:surface.changes` — 40 id: 15 `type:`, 8 `method:`, 5 `handle:`, 5 `hook:`, 4 `trait:`, 3 `fn:`. Все присутствуют в `surface.json`.

Новые хуки этого релиза и их смысл:

| id | Сторона/контракт | Назначение |
|---|---|---|
| `hook:export_ended` | client/listen | Мод-стартовая видеоэкспортация завершилась; число полных кадров, финальный статус |
| `hook:hotbar_attack_indicator_progress` | client/listen | Изменить progress индикатора атаки на кадр; 0..1, 1 скрывает полностью заряженный индикатор |
| `hook:mod_slot_will_change` | server/cancel | Отменяемый момент перед записью стека в мод-слот экипировки |
| `hook:mod_slot_changed` | server/listen | Зафиксированное уведомление после записи |
| `hook:registered_player_command` | server/cancel | Игрок отправил команду с корнем из mod command tree; до парсинга аргументов |

Новые трейты: `ClientHost`, `ServerHost`, `prelude::ExportClientHost`, `prelude::ModSlotsServerHost`; новые functions: `item::mod_slots::native_mod_slot_changed/will_change`, `profiling::guard`; новые handle’ы: `ExportRequest::new`, `PlayerInventoryMove::new`, `PlayerInventorySnapshot::new`, `PlayerRef::send_sidebar`, `ChunkRef::set_transient_forced`.

`surface.notes` — два адресных пояснения: transient-тикеты чанков и `mod_command_raw`; оба с `migrate: "Additive …"` (ничего делать не нужно).

## Parts, capabilities, behaviours

**6 parts** (trait + набор scoped-хуков):

| id | trait | Хуки (примеры) |
|---|---|---|
| `part:block` | `BlockPart` | neighbor_changed, random_tick, tick_block, update_shape, … |
| `part:block_entity` | `BlockEntityPart` | block_entity, block_entity_tick(s), update_tag, … |
| `part:entity` | `EntityPart` | general_entity_tick (goals/behaviors/spawn size — не хуки) |
| `part:fluid` | `FluidPart` | fluid_rules |
| `part:item` | `ItemPart` | tooltip, use_on, use_item, hurt_enemy, … |
| `part:menu` | `MenuPart` | menu_slot_rules, menu_still_valid, menu_transfer |

**12 capabilities:** `ENERGY` (block), `FLUIDS` (block), `ITEMS` (block), `STORAGE` (block, Horizon-specific), `ENTITY_AUTOMATION`, `ENTITY_ENERGY`, `ENTITY_FLUIDS`, `ENTITY_ITEMS`, `ITEM_ENERGY`, `ITEM_FLUIDS`, `ITEM_ITEMS`, плюс manifest-возможность `registries` (новые блоки/предметы/эффекты из `data/`, API 0.2). Handler’ы: `dyn EnergyHandler`, `dyn ResourceHandler<ItemResource|FluidResource>`, `dyn ItemStorage`.

**2 behaviour:** `add_to_merging` (файлы set/pool/processor с `horizon:add_to`, приоритет `horizon:priority`, по умолчанию 1000) и `block_entity_templates` (блок мода без своего block entity type наследует класс шаблона).

**4 macro:**

- `Wire` — derive owned-value encoding для native/WASM; атрибуты `crate`, `via`, `internal_field_layouts`.
- `horizon_mod` — подписки + `hooks()` + WASM-экспорт; `#[listener(priority = <i32>, receive_cancelled)]`.
- `horizon_part` — scoped-подписки для 7 part-трейтов; `#[listener]` запрещён.
- `if_installed!` — один guard для опциональной зависимости в native (`#[cfg(feature)]`) и WASM (feature + `is_loaded`).

## Как искать

```powershell
$SDK = "C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk"
$s = Get-Content "$SDK\surface.json" -Raw | ConvertFrom-Json

# Все хуки по тегу "harvest"
$s.hooks | Where-Object { $_.id -match 'harvest|crop' } | Select-Object id,side,contract,doc | Format-List

# Сигнатура метода PlayerRef
$s.handles | Where-Object { $_.id -like 'handle:PlayerRef::*' } | Select-Object id,signature

# Поля типа
($s.types | Where-Object { $_.id -eq 'type:ExportRequest' }).fields | Format-Table id,type,doc

# Методы трейта ServerHost
($s.traits | Where-Object { $_.id -eq 'trait:ServerHost' }).bounds
```
