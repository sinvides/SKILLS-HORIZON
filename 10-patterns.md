# 10 — Практические рецепты

Паттерны ниже — типовая последовательность действий для модера. Всегда проверяйте точные сигнатуры в `$SDK\surface.json`.

## 1. Минимальный мод

```rust
use mod_api::{Hooks, PlayerLoggedInEvent, ServerHost, Text};

#[derive(Default)]
struct Mod;

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn player_logged_in(&self, host: &mut dyn ServerHost, e: &mut PlayerLoggedInEvent<'_>) {
        if let Some(p) = host.player(e.player) {
            let _ = p.tell(host, Text::literal(format!("hello, {}", e.name)));
        }
    }
}
```

Источник: `api/src/lib.rs:12-30`, макро `macros/src/lib.rs:332-342`.

## 2. Приоритет и «получать отменённые»

```rust
#[mod_api::horizon_mod]
impl Hooks for Mod {
    #[listener(priority = 100, receive_cancelled)]
    fn player_chat(&self, host: &mut dyn ServerHost, e: &mut PlayerChatEvent<'_>) { /* … */ }
}
```

`receive_cancelled` компилируется только на отменяемом хуке; приоритет по убыванию, затем порядок зависимостей.

## 3. Регистрация предмета/блока и part

```rust
#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn mod_api::Registrar, cx: &mod_api::RegistrationContext) {
        let key = r.item_key("my_mod:custom_item");          // ItemsRegistrar
        r.attach_item_part(key, MyItemPart);                 // ItemPart
        let block = r.block_key("my_mod:custom_block");      // BlocksRegistrar
        r.attach_block_part(block, MyBlockPart);
        // отказ регистрации с именем мода:
        // cx.refuse("invalid id: …");
    }
}

#[mod_api::horizon_part]
impl ItemPart for MyItemPart {
    fn use_on(&self, host: &mut dyn ServerHost, event: &mut UseOnEvent<'_>) { /* … */ }
}
```

Источники: `api/src/parts/items.rs:1890+`, `blocks.rs:18+`, `07-parts.md`.

## 4. Capability (энергия/жидкости/слоты)

```rust
fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.block_capability(&mod_api::ENERGY, &my_handler, |_host, _side, _level, _pos| {
        Some(Box::new(MyEnergyHandler))
    });
    // default-провайдер уже есть в игре:
    // r.block_container(block, …);
    // r.block_fluids(block, …);
}
```

Правила: `before_game → игра → остальные`, первый ответивший побеждает; `Capability<T>` несёт `owner: Option<&'static str>`; `checked()` отклоняет answer > asked. `EnergyHandler` работает только в транзакции. Источники: `07-parts.md`, `vocab/src/item/capability.rs`, `energy_capability.rs`.

## 5. Рецепт и книга рецептов

1. `r.register_recipe_type("my_mod:my_type")` — read-only тип или `r.add_recipe_serializer(...)` с Wire-кодеком.
2. Реализовать `CraftingRecipeKind`: `decode(json)` (без поля `type`), `matches`, `assemble` (counts 1..=99), `remaining_items`, `write` (≤1 МиБ wire).
3. `r.recipe_book_type("my_mod:my_book")` (≤256 байт, ≤1024 книг, только свой namespace).
4. Связать меню: `r.menu_recipe_book(menu_key, book_decl)` (`api/src/parts/menus.rs:8-60`).

Ингредиенты: `Ingredient {items, order, custom, children, rule, display}`; NeoForge-совместимый JSON разбирается `__private/ingredient_parser.rs`.

## 6. Payload (кастомный пакет)

```rust
#[derive(Wire, PayloadCodec)]
struct MyPayload { value: u32 }

fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.add_typed_payload::<MyPayload>("my_mod:payload", Direction::ToClient, ...);
}
```

Правила: схема = детерминированный FNV-хэш полей; токен привязан к frozen `load`-поколению; отправка сверяет токен и падает, если мод отключён или load устарел; паника в receiving-колбэке выключает его навсегда;.client-bound payload накладывает client requirement на пакет. Источники: `07-parts.md`, `08-world-item-wire.md` (`payload/`).

## 7. Мироген (только native!)

```rust
fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
    r.add_biome_source("my_mod:source", MyBiomeSource);
    r.add_density_function_type("my_mod:df", |json| /* decode */);
    r.add_chunk_generator("my_mod:gen", MyChunkGenerator);
}
```

Трейты чистые: `possible_biomes`/`noise_biome` (allocation-free), `DensityFunction::{range,varies_with_y,sample,fill}`, `ChunkGenerator::{build_terrain,vanilla_stages}`. Никакого Host, никаких записей вне `ChunkAccess`, детерминизм от seed. В WASM эти три регистрации паникуют.

## 8. Транзакция и перемещение ресурсов

```rust
mod_api::run_transaction(host, |tx| {
    let a = from.capability(&ITEMS, ...)?.ok_or(...)?;
    let b = to.capability(&ITEMS, ...)?.ok_or(...)?;
    move_resources(&a, &b, Some(&filter), tx)?;
    Ok(())
});
```

`Ok` → commit, `Err`/panic → abort; вложенные транзакции, оставленные открытыми, абортируются первыми. Подделка `TransactionSeal` невозможна. Источник: `vocab/src/item/transaction.rs:163-188`.

## 9. Клиентский рендер

- `r.register_key_mapping("my_mod:key")` (`api/src/parts/key_mappings.rs:30`).
- Реализовать клиентский хук и получить `&mut dyn ClientHost`; рисовать через `DrawContext` (`host/draw.rs:26+`): `size`, `quad`, `fill`, `sprite`, `item`, `text`, `gui_nine_slice`, `draw_scene`.
- Для 3D: `BlockEntityDrawContext` (PoseStack, `light`, `cube`, `model`, `fluid_box`), `WorldDrawContext` (instance groups, lines, quads).
- Для geometry чанков: реализовать `SectionGeometry` и зарегистрировать через `add_section_geometry` хук; лимиты 262144 quads / 32 МиБ на секцию.
- Для поз: `r.register_arm_pose(...)` + хуки `get_arm_pose`/`arm_pose_transform`.

## 10. Команда

1. `r.add_command_argument("my_mod:arg", ...)` (`api/src/parts/command_arguments.rs:4`).
2. Слушать `hook:registered_player_command` (новый в этом релизе): срабатывает после ввода команды с корнем из mod command tree и проверки права, **до парсинга аргументов**; текст без `/`, недоверенный; вернуть `Flow::Cancel`, чтобы обработать самому.
3. Для вывода: `ServicesServerHost::commands()` → `run_command`, `feedback`.

## 11. Chunk ticket на одну операцию

`handle:ChunkRef::set_transient_forced(host, controller, operation_id, value, natural_spawning)` — держит чанк runtime-only тикетом; не сохраняется, не listing в `mod_forced_chunks`, не передаётся в `validate_tickets`, заканчивается при закрытии уровня. Идеально для поиска точки телепорта.

## 12. Тестирование мода

- Использовать `mod_api::testing::with_mods(&[…], || { … })` (`api/src/testing.rs:4-12`); `FakeHost` реализует Host/ServerHost/ClientHost/Backends.
- Нереализованный метод `FakeHost` паникует с именем — реализуйте нужный area или используйте `impl_*_areas!(Type, except(...))`.
- Проверять фазы: тест double в `load_state.rs:190-209` показывает, как проверять `current_phase()`.
- Для wire-совместимости смотреть `vocab/src/wire/wire_layout_tests.rs` (golden bytes) и `depth_tests.rs`.
- Compile-fail проверки типов хоста: `vocab/src/hooks_tests.rs:682-884`.

## 13. Поиск нужного API по задаче

```powershell
$SDK = "C:\Users\novvyim\Documents\farmersdelight\.horizon\sdk"
$s = Get-Content "$SDK\surface.json" -Raw | ConvertFrom-Json
# Хуки по ключевому слову
$s.hooks | Where-Object { $_.doc -match 'crop|harvest' } | Select-Object id,side,contract
# Все методы PlayerRef
$s.handles | Where-Object { $_.id -like 'handle:PlayerRef::*' } | Select-Object id,signature
# Описание capability
$s.capabilities | Where-Object { $_.id -like '*energy*' } | Select-Object id,doc
```
