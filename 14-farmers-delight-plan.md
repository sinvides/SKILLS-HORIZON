# 14 — План порта Farmer's Delight на Horizon SDK

Рабочая папка проекта: `C:\Users\novvyim\Documents\farmersdelight`. SDK: `C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk`.

Это дорожная карта, а не готовый код. Точные сигнатуры всегда сверяйте в `surface.json`. См. также `10-patterns.md`.

## 0. Принцип порта

Farmer's Delight — в основном **контент + поведения блоков/предметов + кастомные рецепты + block entity**. Всё это покрывается:

| Подсистема FD | Механизм Horizon |
|---|---|
| Блоки (доска, кастрюля, плита, корзина, коврики, дикие растения, crops) | `BlocksRegistrar::{block_key, attach_block_part, attach_block_part_tag}`, `BlockPart` |
| Предметы (ножи, посуда, еда, тесто, семена) | `ItemsRegistrar::{item_key, attach_item_part, register_tooltip_appender}`, `ItemPart` |
| Block entity (кастрюля, доска, контейнеры) | `BlockEntitiesRegistrar::{declare_block_entity_type, attach_block_entity_part, declare_block_entity_part_state}`, `ModBlockEntity`/`ModContainer` |
| Слоты/жидкости/энергия | capabilities `ITEMS`, `FLUIDS`, `STORAGE`, `ENERGY`; `default_capabilities::{block_container, block_fluids}` |
| Рецепты (cutting board, cooking pot) | `register_recipe_type` + `add_recipe_serializer`, `CraftingRecipeKind`, `RecipeRule`, `recipe_book_type`, `menu_recipe_book` |
|-growth/сбор урожая | scoped хуки `random_tick`, `tick_block`, `harvest`, `use_on`, `can_sustain_plant_v2` |
| Синхронизация состояния | `ModRevision`, payload (`add_typed_payload`), attachment-хранилище при необходимости |
| Клиентский UI/рендер | `draw.rs` (DrawContext/BlockEntityDrawContext), `screens.rs`, item model context, sounds/particles |
| Данные/теги/локализация | datapack registries, data maps, tags, `behaviour:add_to_merging` |

**Нет необходимости** в worldgen-интерфейсах (chunk generator/biome source/density function), поэтому WASМ-ограничения из `11-pitfalls.md` здесь не мешают — мод можно собрать и нативно, и в WASM.

## 1. Каркас и инфраструктура (фаза 0)

1. Создать крейт с `mod_api` зависимостью, `#[horizon_mod] impl Hooks` (шаблон из `api/src/lib.rs:12-30`).
2. Настроить тесты: `mod_api::testing::with_mods` + `FakeHost` (`api/src/testing.rs:4-12`); TODO-тесты для каждого registration-вызова.
3. Зафиксировать namespace `farmersdelight` и сверить с manifest-owned namespaces (`parts/owned_namespaces.rs:4-34`).
4. Проверить, что сборка проходит и с `wasm32` (feature `wasm-guest` для тестов транспорта).

**Критерий готовности:** пустой мод загружается, register вызывается, тесты зелёные.

## 2. Базовый контент (фаза 1)

Для каждой группы предметов/блоков:

```rust
fn register(&self, r: &mut dyn Registrar, cx: &RegistrationContext) {
    let knife = r.item_key("farmersdelight:knife");
    r.attach_item_part(knife, KnifePart);
    let board = r.block_key("farmersdelight:cutting_board");
    r.attach_block_part(board, CuttingBoardPart);
    r.attach_block_part_tag("farmersdelight:cutting_surfaces", CuttingBoardPart);
}
```

- Все ID — только в своём namespace; дубликатыparts одного `type_name` на объект приведут к отказу (`parts/unions.rs.in:1-3`).
- Для tag-привязок помнить: они разрешаются **заново** при открытии мира и `/reload`, сохраняется более ранний по `mod_index` (`parts/shared.rs:404-543`).
- РегистрацияATOMарна: при `cx.refuse(...)` все декларации мода откатываются чекпоинтом (`registration_refusal.rs:28-79`).

**Критерий:** все блоки/предметы регистрируются, ключи резолвятся, отказов нет.

## 3. Block entity и capability (фаза 2)

1. `declare_block_entity_type(...)`, при необходимости `block_entity_type_key` и `set_block_entity_transform` (для структур).
2. `ModBlockEntity` + `ModRevision` (`item/containers.rs:13-52,194-199`); каждое `DerefMut` двигает revision — дешёвая замена сравнения содержимого.
3. Слоты: либо `r.block_container(...)` (встроенный провайдер), либо свой `r.block_capability(&ITEMS, …)` с `before_game` только если нужно перехватить ванильный ответ. Пример из доков: `r.block_capability(&ITEMS, &bin, |…| Some(Box::new(Voids)))`.
4. Жидкости кастрюли: `r.block_fluids(...)` + capability `FLUIDS`; либо свой `FluidHandler`. Помнить: первый ответивший побеждает, `before_game → игра → остальные` (`parts/capabilities.rs:122-155`).
5. Все мутации — через `run_transaction(host, |tx| …)` (`item/transaction.rs:163-188`); abort при `Err`/panic. `merge_data/replace_data` откатываются, `set_changed` — нет.

**Критерий:** открытие/закрытие контейнера, вставка/извлечение предметов и жидкостей, корректный abort.

## 4. Рецепты (фаза 3)

Кастомные типы рецептов FD (cutting board, cooking pot):

1. `r.register_recipe_type("farmersdelight:cutting")` или `r.add_recipe_serializer(...)` — тот тоже требует Wire-кодека.
2. Реализовать `CraftingRecipeKind`: `decode(json)` (без поля `type`), `matches`, `assemble` (counts 1..=99), `remaining_items`, `write` (≤1 МиБ).
3. Ингредиенты: `Ingredient` с `items/order/custom/children/rule/display`; поддерживаются NeoForge-формы (`compound`, `intersection`, `difference`, `components`) через `__private/ingredient_parser.rs`.
4. Книга рецептов: `r.recipe_book_type("farmersdelight:book")` (≤256 байт, ≤1024 книг), связать с меню `r.menu_recipe_book(...)`.
5. Для «простых» преобразований (ставка, красильня) можно обойтись 15 готовыми `RecipeRule` (`item/recipe_rule.rs:135`).

**Критерий:** рецепт читается из JSON, матчится, собирается, остатки корректны, книга показывает категории.

## 5. Crops и взаимодействия (фаза 4)

- `BlockPart` с `random_tick`/`tick_block` для роста; детерминированный RNG — `LevelRandomHost::random()`/`set_random()`, не `std::rand`.
- Хуки `can_sustain_plant`, `may_place_on`, `can_survive` (`world/survival.rs` нативные вызовы) — только если нужна замена ванильных правил.
- Сбор урожая: scoped хуки `harvest`, `use_on` (`ItemPart`/`BlockPart`) + `survival` проверки; держите ответ в write boundary — `ItemStack` проверяет лимиты на записи, не в рекорде (`item/item_stack.rs:46-58`).
- Дикие растения: `GroundProvider` (`world/ground.rs:45`) или обычные block part’ы.

**Критерий:** рост детерминирован, сбор не ломает границы стека, tag-parts корректно пересчитываются при `/reload`.

## 6. Меню, клиент, синхронизация (фаза 5)

- `MenuPart` (`menu_slot_rules`, `menu_still_valid`, `menu_transfer`), `MenuSlotPlace` для слотов без блока.
- Прогресс кастрюли/доски: `ModRevision` + typed payload (`add_typed_payload`) или attachment с `sync: true` (`runtime/attachments.rs`, `AttachmentPolicy`). Payload публикуется **после root commit**.
- Клиент: `DrawContext`/`BlockEntityDrawContext` для рендера, `screens.rs` для экранов, `register_tooltip_appender` с якорями (23 ванильных), звуки/партиклы locality через `ClientHost` (часть — в очередь на кадр).
- Не забудьте `client_requirements`: client part или обязательный client payload делает мод нетолько-server (`parts/client_requirements.rs`).

**Критерий:** GUI работает, состояние синхронизируется, клиентская часть не ломает server-only установку.

## 7. Данные, теги, локализация (фаза 6)

- Теги блоков/предметов: `attach_block_part_tag`/`attach_item_part_tag`; `tags()` — `#[service]` только в доступной фазе.
- Data maps: `typed_entries!`, latest file wins, `#tag`, replace/remove (`world/data_maps.rs`).
- Datapack registry для кастомных данных мода: плоская схема полей, atomарная загрузка (`world/datapack_registry*.rs`).
- `behaviour:add_to_merging` позволяет добавлять записи в чужие structure sets/pools/processor lists через `horizon:add_to` (приоритет по `horizon:priority`, по умолчанию 1000).

## 8. Верификация и качество (фаза 7)

- `with_mods` + `FakeHost` тесты на каждую регистрацию и capability.
- `profiling::guard`/`install(provider)` — измерить hot-path (тик кастрюли, рецикл рецептов).
- `update-knowledge.ps1 -CheckOnly` перед обновлением SDK: сверить commit/хеш поверхности.
- Проверка WASM-сборки: `cargo build --target wasm32-… --features wasm-guest` (через инструменты Horizon launcher).

## Риски и как их избежать

| Риск | Митигация |
|---|---|
| Отказ регистрации из-за чужого namespace | `owned_declaration_id`, все ID префиксованы `farmersdelight:` |
| Два part одного вида на блок | один `type_name` на объект; tag-parts дедуплицируются по `mod_index` |
| Capability перехвачен другим модом | явно выбрать `before_game` только там, где это нужно; помнить first-wins |
| Stale хендл block entity | `generation` в `BlockEntityRef`; перерезолвить после изменения блока |
| Нарушение фазы | писать в мир только с `&mut dyn ServerHost` в `World`; RegistrationContext не Host |
| Потеря синхронизации | `ModRevision` + payload после commit; `set_changed` не откатывается |
| Превышение лимитов рецепта | ≤1 МиБ wire-значения; counts 1..=99 |
| Дрейф API при обновлении SDK | `stats-baseline.json` + `update-knowledge.ps1 -CheckOnly` |
