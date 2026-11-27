# 13 — Полный список хуков (775)

> Файл сгенерирован скриптом `update-knowledge.ps1` из `$SDK\surface.json`.
> Коммит: f1bb66f353cf67f2aa4665293fc75c8d91186fc7; игра 26.3; хеш поверхности: 2569252f537f461ff976bcb1882a82e4.
> Для каждого хука указаны сторона, контракт, scope и первое предложение документации.
> Полную документацию смотрите в `surface.json` (поле `doc`) — она часто содержит критичные ограничения.

## Сводка по категориям

| Категория | Хуков |
|---|---:|
| Игрок (player*) | 103 |
| Блоки (block*) | 37 |
| Регистрация (register*) | 35 |
| Сущности (entity*) | 33 |
| Живые сущности (living*) | 31 |
| Экраны (screen*) | 31 |
| Клиент (client*) | 24 |
| Предметы (item*) | 23 |
| Рендер (render*) | 18 |
| Проверки can_* (can*) | 17 |
| События on_* (on*) | 17 |
| Проверки is_* (is*) | 13 |
| Меню (menu*) | 10 |
| Мобы (mob*) | 10 |
| Сервер (server*) | 9 |
| Мир (world*) | 8 |
| Проверки should_* (should*) | 7 |
| Использование (use*) | 7 |
| Жидкости (fluid*) | 6 |
| Камера (camera*) | 6 |
| Чанки (chunk*) | 6 |
| Звук/проигрывание (play*) | 6 |
| Получение (get*) | 5 |
| Взрывы (explosion*) | 5 |
| Уровень (level*) | 5 |
| Добавление (add*) | 5 |
| Prepare (prepare*) | 4 |
| Лут (loot*) | 4 |
| Поршни (piston*) | 4 |
| Наковальня (anvil*) | 4 |
| Рельсы (rail*) | 4 |
| Replay (replay*) | 4 |
| Мод (mod*) | 4 |
| Печь (furnace*) | 4 |
| GUI (gui*) | 4 |
| Транспорт (vehicle*) | 4 |
| Данные (data*) | 3 |
| Подсказки (tooltip*) | 3 |
| Эндер (ender*) | 3 |
| config (config*) | 3 |
| Инвентарь (inventory*) | 3 |
| Мышь (mouse*) | 3 |
| Создание (create*) | 3 |
| right (right*) | 3 |
| Зелья (potion*) | 3 |
| Рецепты (recipe*) | 3 |
| compute (compute*) | 3 |
| brewing (brewing*) | 3 |
| Зачарования (enchant*) | 3 |
| customize (customize*) | 2 |
| apply (apply*) | 2 |
| raid (raid*) | 2 |
| ingredient (ingredient*) | 2 |
| map (map*) | 2 |
| creeper (creeper*) | 2 |
| portal (portal*) | 2 |
| armor (armor*) | 2 |
| debug (debug*) | 2 |
| enchanted (enchanted*) | 2 |
| hopper (hopper*) | 2 |
| dispense (dispense*) | 2 |
| entities (entities*) | 2 |
| trade (trade*) | 2 |
| hanging (hanging*) | 2 |
| game (game*) | 2 |
| exp (exp*) | 2 |
| left (left*) | 2 |
| gather (gather*) | 2 |
| bounce (bounce*) | 2 |
| sound (sound*) | 2 |
| music (music*) | 2 |
| grindstone (grindstone*) | 2 |
| neighbor (neighbor*) | 2 |
| xp (xp*) | 2 |
| experience (experience*) | 2 |
| makes (makes*) | 2 |
| crop (crop*) | 2 |
| may (may*) | 2 |
| component (component*) | 2 |
| custom (custom*) | 2 |
| tick (tick*) | 2 |
| dragon (dragon*) | 2 |
| modify (modify*) | 2 |
| container (container*) | 2 |
| chat (chat*) | 2 |
| vault (vault*) | 2 |
| state (state*) | 2 |
| projectile (projectile*) | 2 |
| arrow (arrow*) | 2 |
| beacon (beacon*) | 2 |
| note (note*) | 2 |
| tab (tab*) | 1 |
| release (release*) | 1 |
| spread (spread*) | 1 |
| station (station*) | 1 |
| hurt (hurt*) | 1 |
| resource (resource*) | 1 |
| dispenser (dispenser*) | 1 |
| enchantment (enchantment*) | 1 |
| window (window*) | 1 |
| affect (affect*) | 1 |
| animal (animal*) | 1 |
| hotbar (hotbar*) | 1 |
| compost (compost*) | 1 |
| food (food*) | 1 |
| fill (fill*) | 1 |
| sculk (sculk*) | 1 |
| damage (damage*) | 1 |
| validate (validate*) | 1 |
| vanilla (vanilla*) | 1 |
| village (village*) | 1 |
| interaction (interaction*) | 1 |
| difficulty (difficulty*) | 1 |
| moisture (moisture*) | 1 |
| rotate (rotate*) | 1 |
| export (export*) | 1 |
| teleport (teleport*) | 1 |
| texture (texture*) | 1 |
| empty (empty*) | 1 |
| model (model*) | 1 |
| command (command*) | 1 |
| time (time*) | 1 |
| minimap (minimap*) | 1 |
| scheduled (scheduled*) | 1 |
| key (key*) | 1 |
| tnt (tnt*) | 1 |
| fall (fall*) | 1 |
| bucket (bucket*) | 1 |
| sprite (sprite*) | 1 |
| viewed (viewed*) | 1 |
| wind (wind*) | 1 |
| weak (weak*) | 1 |
| random (random*) | 1 |
| whitelist (whitelist*) | 1 |
| sleep (sleep*) | 1 |
| movement (movement*) | 1 |
| levels (levels*) | 1 |
| break (break*) | 1 |
| panel (panel*) | 1 |
| visuals (visuals*) | 1 |
| shader (shader*) | 1 |
| weather (weather*) | 1 |
| console (console*) | 1 |
| has (has*) | 1 |
| baby (baby*) | 1 |
| minecart (minecart*) | 1 |
| sponge (sponge*) | 1 |
| falling (falling*) | 1 |
| arm (arm*) | 1 |
| instantiate (instantiate*) | 1 |
| hears (hears*) | 1 |
| remove (remove*) | 1 |
| highlight (highlight*) | 1 |
| contained (contained*) | 1 |
| potential (potential*) | 1 |
| sign (sign*) | 1 |
| recipes (recipes*) | 1 |
| consume (consume*) | 1 |
| farmland (farmland*) | 1 |
| registered (registered*) | 1 |
| critical (critical*) | 1 |
| emissive (emissive*) | 1 |
| permissions (permissions*) | 1 |
| attack (attack*) | 1 |
| crafter (crafter*) | 1 |
| spawn (spawn*) | 1 |
| zoom (zoom*) | 1 |
| pre (pre*) | 1 |
| perform (perform*) | 1 |
| creator (creator*) | 1 |
| friction (friction*) | 1 |
| fire (fire*) | 1 |
| input (input*) | 1 |
| connects (connects*) | 1 |
| bake (bake*) | 1 |
| extend (extend*) | 1 |
| creative (creative*) | 1 |
| respawn (respawn*) | 1 |
| default (default*) | 1 |
| broadcast (broadcast*) | 1 |
| submit (submit*) | 1 |
| stateful (stateful*) | 1 |
| effect (effect*) | 1 |
| cauldron (cauldron*) | 1 |
| dimension (dimension*) | 1 |
| enderman (enderman*) | 1 |
| tags (tags*) | 1 |
| flip (flip*) | 1 |
| campfire (campfire*) | 1 |
| update (update*) | 1 |
| adjacent (adjacent*) | 1 |
| ignited (ignited*) | 1 |
| clone (clone*) | 1 |
| screenshot (screenshot*) | 1 |
| analog (analog*) | 1 |
| health (health*) | 1 |
| crafting (crafting*) | 1 |
| alter (alter*) | 1 |
| toast (toast*) | 1 |
| pickup (pickup*) | 1 |
| items (items*) | 1 |
| biome (biome*) | 1 |
| light (light*) | 1 |
| sweep (sweep*) | 1 |
| thunder (thunder*) | 1 |
| run (run*) | 1 |
| general (general*) | 1 |
| contents (contents*) | 1 |
| tool (tool*) | 1 |
| lightning (lightning*) | 1 |
| finalize (finalize*) | 1 |
| firework (firework*) | 1 |
| blocks (blocks*) | 1 |
| build (build*) | 1 |
| framerate (framerate*) | 1 |
| smoke (smoke*) | 1 |
| datapack (datapack*) | 1 |
| hand (hand*) | 1 |
| target (target*) | 1 |
| bell (bell*) | 1 |
| setting (setting*) | 1 |
| calculate (calculate*) | 1 |
| bonemeal (bonemeal*) | 1 |
| leaves (leaves*) | 1 |
| standalone (standalone*) | 1 |
| extract (extract*) | 1 |

## Игрок — 103

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:player_advancement_done | server | listen | — | A server player completed an advancement, after progress was recorded. |
| hook:player_advancement_progress | server | listen | — | A criterion of a server player's advancement was granted or revoked, after its progress changed and before any completion rewards. A grant or revoke that changes nothing is not heard. `progr… |
| hook:player_arm_swing | server | listen | — | A guest's arm swing was handled by the server. `hand` is `mainhand`. Server-side. |
| hook:player_attack_cooldown_reset | server | listen | — | A server player reset their attack strength by swinging (`handlePunch`). The swing and reset have already happened. The player's state is not swapped in. Server-side. |
| hook:player_bed_enter | server | cancel | — | A server player is about to enter a bed after the sleep checks pass. Set `cancel` to keep them out. The player's state is swapped in. |
| hook:player_bed_leave | server | listen | — | `PlayerWakeUpEvent`: a server player is getting out of the bed at `pos` (`Player.stopSleepInBed`), heard first, while they still read as sleeping there. `wake_immediately` is vanilla's flag … |
| hook:player_break_speed | both | cancel | — | A player's destroy speed for the block at `pos` may be changed or canceled. |
| hook:player_brewed_potion | server | listen | — | A server player took `stack` from a brewing stand bottle slot (`BrewingStandMenu.PotionSlot.onTake`): `player` is their UUID and `player_entity_id` their network id. |
| hook:player_bucket_entity | server | listen | — | A server player caught a mob in a bucket, after it was removed and the filled bucket was given. Server-side. |
| hook:player_bundle_item_select | server | listen | — | A server player selected a bundle item in `slot` at `index`. The guest's state is not swapped in during packet handling. |
| hook:player_change_beacon_effect | server | listen | — | A server player changed a beacon's selected effects, after they were stored. Each selected effect is an `Option<EffectKey>`; None means no effect. Server-side. |
| hook:player_changed_dimension | server | listen | — | `player` (`name`) changed dimension (NeoForge's `PlayerChangedDimensionEvent`): `from` and `to` are dimension ids (`minecraft:overworld`, `minecraft:the_nether`, `minecraft:the_end`). Heard … |
| hook:player_client_loaded_world | server | listen | — | A server player finished loading the world around them after joining, respawning or changing dimension. The guest's state is not swapped in. Server-side. |
| hook:player_clone | server | listen | — | A player's data was copied to their new player (NeoForge's `PlayerEvent.Clone`, from `ServerPlayer.restoreFrom`): `was_death` is true after a death, false when they left the End after the cr… |
| hook:player_command | server | cancel | — | A command a player typed (NeoForge's `CommandEvent`, before `Commands.performCommand` runs it), without its slash: any command, vanilla's and the mods' own, also one the player may not run. … |
| hook:player_commands_sent | server | collect | — | The command tree a server sends a player (NeoForge's and Paper's "commands sent to a player" stage): when they join and when their level changes (`/op`, `/deop`, the LAN settings). `names` a… |
| hook:player_container_close | server | listen | — | `player` (`name`) closed the menu `player_container_open` told of (NeoForge's `PlayerContainerEvent.Close`, posted in `ServerPlayer.doCloseContainer` after the menu's `removed`): they closed… |
| hook:player_container_open | server | listen | — | `player` (`name`) opened a menu (NeoForge's `PlayerContainerEvent.Open`, posted when `ServerPlayer.openMenu` sets the new `containerMenu`): any menu, vanilla or a mod's. `menu` is the menu t… |
| hook:player_deep_sleep | server | listen | — | A server player has slept for 100 ticks in a bed and now counts as deeply asleep for the night-skip check. |
| hook:player_destroy_item | server | listen | — | The item `item` of the server player `player` (`name`) broke in `slot` (`mainhand`, `offhand`, `head`, `chest`, `legs`, `feet`, `body` or `saddle`): `LivingEntity.onEquippedItemBroken`, Bukk… |
| hook:player_destroyed_block | server | listen | — | A player's break removed the block `state` from `pos`: the `Block.destroy(level, pos, state)` call `ServerPlayerGameMode.destroyBlock` makes only after `Level.removeBlock` succeeded, before … |
| hook:player_died | server | listen | — | `player` died: where `ServerPlayer.die` starts, with the death message's key when the game knows it (`death.attack.lava`; none for a message it builds from the combat). It only hears. Server… |
| hook:player_edit_book | server | cancel | — | A server player's book edit or signing packet is about to be applied. `pages` is its page count; `signing` means the packet has a title. Set `cancel` to drop the edit. |
| hook:player_egg_throw | server | listen | — | A server player threw an egg, after its projectile was launched and the use was applied. Server-side. |
| hook:player_elytra_boost | server | listen | — | A server player used a firework rocket to boost while gliding, after the rocket was launched and consumed. Server-side. |
| hook:player_enchant_item | server | listen | — | A server player enchanted `item` at an enchanting table (`EnchantmentMenu.clickMenuButton`): `enchantments` are the ones it was given, in order, as (id, level). `item` is the enchanted stack… |
| hook:player_exp_cooldown_change | server | listen | — | A server player's XP orb pickup cooldown changed to `ticks`. It is reported after the value changes. Server-side. |
| hook:player_fish | server | cancel | — | A server player's fishing rod, with `state`: 0 the cast (`FishingRodItem.use` throwing the bobber), 1 a fish biting (`FishingHook.catchingFish`), 2 the reel-in of a bite, which gives the cat… |
| hook:player_flower_pot_manipulate | server | listen | — | A server player put a plant into a flower pot, after the potted block state was stored and the item consumed. `plant` is the item id and `pos` the pot position. Server-side. |
| hook:player_flyable_fall | server | listen | — | NeoForge's `PlayerFlyableFallEvent`: server player `player` (`name`) landed after falling `distance` blocks at damage multiplier `multiplier` while allowed to fly (a creative or spectator pl… |
| hook:player_game_mode_changed | server | cancel | — | A server player's game mode is about to change (NeoForge's `PlayerChangeGameModeEvent`): from `from` to `to`, both the shared `GameMode` used by commands and `PlayerRef`. `player` is the UUI… |
| hook:player_handshake | server | cancel | — | The handshake of a connection that is about to log in or be transferred in (Paper's `PlayerHandshakeEvent`), before the login starts and before the protocol version, the proxy's forwarding, … |
| hook:player_harvest_check | both | collect | — | A player's ability to harvest the block at `pos` may be changed. |
| hook:player_heart_type | client | listen | — | Which hearts the local player's health bar draws this frame (NeoForge's `PlayerHeartTypeEvent`, from `Gui.HeartType.forPlayer`): `kind` comes in as vanilla's pick (poisoned, else withered, e… |
| hook:player_input | server | listen | — | A guest sent the server's current `PlayerInput` flags, after they were applied to the hub. The guest's state is swapped in. Server-side. |
| hook:player_insert_lectern_book | server | listen | — | A server player inserted a book into a lectern, after the block entity and inventory changed. `book` is the item id. Server-side. |
| hook:player_inventory_changed | server | listen | — | `player_inventory_changed(player, stacks)`: a server player's inventory changed, at the moment vanilla's `InventoryChangeTrigger` is checked (the per-tick check found another item or count i… |
| hook:player_item_cooldown | server | cancel | — | An item cooldown is about to start for a server player. `item` is the item id and `ticks` its duration. The player's state is not swapped in. Set `cancel` to skip starting the cooldown. Serv… |
| hook:player_item_frame_change | server | listen | — | A server player changed an item frame after its contents or rotation changed. `action` is `put`, `rotate`, `remove_item` or `break`; `item` is empty when no item remains, and `rotation` is t… |
| hook:player_item_mend | server | listen | — | Mending repaired a server player's item with experience from an orb. `repair` is durability restored and `experience` is the orb's value. Server-side. |
| hook:player_item_smithed | server | listen | — | `PlayerEvent.ItemSmithedEvent`: a server player took `result` from a smithing table (`SmithingMenu.onTake`, or `onQuickCraft` for a shift-click): `player` is their UUID and `player_entity_id… |
| hook:player_jump | server | listen | — | A guest's accepted movement made the server jump them from the ground. Server-side. |
| hook:player_kicked | server | listen | — | A network or fake guest was kicked, after the hub recorded the rendered `reason`. The guest's state is swapped in unless they were already removed in the same poll. |
| hook:player_launch_projectile | server | listen | — | A server player launched a projectile item, after it was created. `item` is the projectile's held item. |
| hook:player_leaving | server | listen | — | `player` (`name`) is about to leave, with the plain-text `reason` the connection ended with (a kick's reason, `Disconnected`, `Timed out`, or `Server closed` when the server stops). Heard be… |
| hook:player_lectern_page_change | server | listen | — | A server player changed the page of a lectern, after its page and redstone pulse changed. `page` is the zero-based new page. Server-side. |
| hook:player_level_change | server | listen | — | A server player's experience level changed, after the new level was applied. |
| hook:player_load_from_file | server | listen | — | A player was loaded from the world's save (NeoForge's `PlayerEvent.LoadFromFile`, `PlayerList.loadPlayerData`): their `.dat` has been read and applied, and they are not placed in a level yet… |
| hook:player_logged_in | server | listen | — | `player` (`name`) joined the game (NeoForge's `PlayerLoggedInEvent`): placed in the world and listed in `host.players().server_players()`, so `PlayerRef::send_payload` reaches them. Once a j… |
| hook:player_logged_out | server | listen | — | `player` (`name`) left the game (NeoForge's `PlayerLoggedOutEvent`), by any path: a lost connection, a kick, the server stopping or failing. Once for each player `player_logged_in` told of, … |
| hook:player_login | server | cancel | — | A player whose login the server has accepted (NeoForge's `PlayerNegotiationEvent` stage): the name, whitelist, ban and server-full checks have passed and the player holds a place, but their … |
| hook:player_login_profile | server | listen | — | A player's game profile at login, before the server sends the login success: the UUID and name the login authenticated and the properties it would send. Change `properties` to send a differe… |
| hook:player_loom_pattern_select | server | listen | — | A server player selected a loom pattern, after the loom menu accepted the button. `pattern` is the zero-based button index. Server-side. |
| hook:player_map_filled | server | listen | — | A server player filled an empty map, after the filled map and its saved data were created. Server-side. |
| hook:player_move | server | cancel | — | A player's movement report is about to be applied: they would move from `from` to `to`, or turn from `from_rotation` to `to_rotation` (`[yaw, pitch]`). Heard once for each validated report w… |
| hook:player_move_packet | server | listen | — | A guest's client sent a movement packet and the server's own validation accepted it (vanilla's `ServerGamePacketListenerImpl.handleMovePlayer`, the flying packet of a packet library). Heard … |
| hook:player_name_entity | server | listen | — | A server player named a mob with a name tag, after its name and persistence changed and the tag was consumed. Server-side. |
| hook:player_name_format | both | collect | — | A player's display name was formatted. Replace `displayname` to change it. Both sides: `context.side()` says which. It runs wherever vanilla asks `Player.getDisplayName()`: when a chat line,… |
| hook:player_open_sign | server | listen | — | A server player opened a sign for editing, after the editor state was made. `front` selects the front or back side. Server-side. |
| hook:player_passage_cross | server | cancel | — | `player`'s client crossed `passage` (arismoko/horizon#3775), one of the player's level's, from `from` (its feet before), and the server is about to follow: the move to `from` passed the move… |
| hook:player_pick_item | server | cancel | — | A server player picked an item from a block or entity, before it enters the hotbar. `pos` is zero for an entity; `entity_id` is zero for a block. The player's state is swapped in. Set `cance… |
| hook:player_pickup_arrow | server | listen | — | A server player picked up an arrow after it was removed and its pickup was applied. `item` is the arrow's pickup item id. Server-side. |
| hook:player_pong | server | listen | — | A guest's client answered a ping (`ServerboundPongPacket`, vanilla's `ServerGamePacketListenerImpl.handlePong`): `id` is the number the ping carried. The mod sends the ping itself with `play… |
| hook:player_ready_arrow | server | listen | — | A server player released a drawn bow with `arrow` selected, by the use-item key or a mod's `LivingRef::release_using_item`. The player's state is swapped in. |
| hook:player_recipe_book_click | server | listen | — | A server player's recipe book requested a known recipe be placed in their crafting grid. `recipe` is the recipe id; `all` is the shift click form. Server-side. |
| hook:player_recipe_book_settings_change | server | listen | — | A server player's authoritative recipe book pair changed. `book` is a typed RecipeBookIdentity, never a custom vanilla ordinal. Rejected and unchanged custom requests do not notify. The gues… |
| hook:player_recipe_discovered | server | cancel | — | A recipe is about to be unlocked for a server player. Set `cancel` to keep it locked. The player's state is not swapped in. Server-side. |
| hook:player_respawn_position | server | listen | — | `PlayerRespawnPositionEvent`: where `player` respawns, once the server has found it: the bed or anchor they stand up at (facing it), or the world spawn's free column. `original_level` and `o… |
| hook:player_respawned | server | listen | — | `player` (`name`) respawned (NeoForge's `PlayerRespawnEvent`): at the end of `PlayerList.respawn`, once they are placed and their health, food and experience reset, with their state swapped … |
| hook:player_riptide | server | listen | — | A server player launched with a riptide trident, after the velocity, spin attack and grounded lift have been applied. The player's state is swapped in. No reply is needed. |
| hook:player_save_to_file | server | listen | — | A player was saved to the world's store (NeoForge's `PlayerEvent.SaveToFile`, `PlayerList.save`): when they leave or the world closes, when a dedicated or integrated server saves its guests,… |
| hook:player_set_spawn | server | cancel | — | NeoForge's `PlayerSetSpawnEvent`: a server player's respawn point is about to be set (`ServerPlayer.setRespawnPosition`), once for each call vanilla makes: every sleep in a bed (the same bed… |
| hook:player_shear_entity | server | cancel | — | A player shearing a mob is about to do so. Set `cancel` to leave the mob and shears unchanged. The guest's state is swapped in. |
| hook:player_shield_disable | server | listen | — | A server player's shield was disabled by a blocked melee hit. The shield cooldown is set immediately after this call. Server-side. |
| hook:player_spawn_phantoms | server | replace | — | `PlayerSpawnPhantomsEvent`: the phantom spawner is about to decide whether to try a spawn near a non-spectator server player, before its difficulty and rest rolls. `result` starts empty, mea… |
| hook:player_sprint | server | listen | — | A server player's sprint started or stopped: their client sent `START_SPRINTING` or `STOP_SPRINTING` (the sprint key, a double tap forward, or letting go) and the server's player is now `spr… |
| hook:player_start_spectating_entity | server | listen | — | A server player started spectating `entity_id`, after their camera moved to it (`ServerPlayer.setCamera` with a new target: a spectator's click or `/spectate`) and their client was told. Hea… |
| hook:player_start_tracking | server | listen | — | A client started tracking an entity (NeoForge's `PlayerEvent.StartTracking`, posted at the end of `ServerEntity.addPairing`): `player` (`name`) is now sent `entity` (its ID, `uuid` its UUID,… |
| hook:player_stat_award | server | cancel | — | A statistic is about to be awarded to a server player, before its count and scoreboard criteria change. `stat_type` and `stat` are ids such as `minecraft:mined` and `minecraft:stone`, and `v… |
| hook:player_stays_on_ground_surface | both | listen | — | The player's crouch edge backoff (`Player.maybeBackOffFromEdge`) asks whether the player is staying on the ground surface (`Player.isStayingOnGroundSurface`, vanilla: the shift key is down).… |
| hook:player_stonecutter_recipe_select | server | listen | — | A server player selected a stonecutter recipe, after the menu accepted its button. `recipe` is the zero-based button index. Server-side. |
| hook:player_stop_spectating_entity | server | listen | — | A server player stopped spectating `entity_id`, after their camera returned to the player. |
| hook:player_stop_tracking | server | listen | — | A client stopped tracking an entity (NeoForge's `PlayerEvent.StopTracking`, posted at the end of `ServerEntity.removePairing`): it went out of range, left the level or died, or `player` (`na… |
| hook:player_stop_using_item | server | listen | — | A server player released the use-item key, or a mod's `LivingRef::release_using_item` did, before the item finished being used. The player's state is swapped in. |
| hook:player_swap_hands | server | cancel | — | Heard before a non-spectator player's swap-hands action. The two mutable stacks start as the off-hand and main-hand stacks; the hands receive the listener's outputs unless it cancels. slots.… |
| hook:player_swap_with_equipment_slot | server | listen | — | A server player swapped their main and off hands, after both inventory slots changed. Server-side. |
| hook:player_switch_hotbar_slot_post | server | listen | — | `PlayerSwitchHotbarSlotEvent.Post`: a server player switched from hotbar slot `old_slot` to `new_slot` (0 to 8), after the selected slot changed and a main-hand item use stopped. Fired only … |
| hook:player_switch_hotbar_slot_pre | server | cancel | — | `PlayerSwitchHotbarSlotEvent.Pre`: a server player is switching from hotbar slot `old_slot` to `new_slot` (0 to 8), after the slot range check and before the selected slot changes. Fired onl… |
| hook:player_tab_list_name_format | server | collect | — | ServerPlayer.getTabListDisplayName: the name the Tab list shows for `player`, None to let the client choose it. Replace `display_name` to change it. It runs while the Tab list is built. Answ… |
| hook:player_take_lectern_book | server | listen | — | A server player took the book from a lectern, after the menu and block entity changed. `book` is the removed item id. Server-side. |
| hook:player_teleport_end_gateway | server | cancel | — | A server player is about to travel through an End gateway at `gateway`. Set `cancel` to leave them at the entrance; the gateway is not consumed and its cooldown does not start. Server-side. |
| hook:player_teleported | server | listen | — | A server player a command teleported (NeoForge's `EntityTeleportEvent`, for a player): `/tp` and `/teleport`, inside their level or into another one. `from` and `to` are their feet before an… |
| hook:player_tick_post | both | listen | — | After a player's tick on both logical sides (NeoForge 26.3 `PlayerTickEvent.Post`). Non-cancellable, including death-screen ticks. `player` is the same identity as in `player_tick_pre`; on t… |
| hook:player_tick_pre | both | listen | — | Before a player's tick on both logical sides (NeoForge 26.3 `PlayerTickEvent.Pre`). Non-cancellable, including death-screen ticks. `player` identifies the ticked player; on the server their … |
| hook:player_toggle_entity_age_lock | server | listen | — | A server player toggled an ageable mob's age lock with a golden dandelion, after the lock and item use changed. |
| hook:player_toggle_flight | server | cancel | — | A player's client started (`flying`) or stopped flying (vanilla's `handlePlayerAbilities`, which honours it only for a player who may fly: creative or spectator), heard once for each change,… |
| hook:player_toggle_sneak | server | listen | — | A guest's client changed sneaking in its player input packet, after the hub applied the new state. The guest's state is swapped in. Server-side. |
| hook:player_totem | server | listen | — | A totem of undying saved the server player `player` (`name`): their hurt would have killed them and the totem held in either hand fired (`LivingEntity.checkTotemDeathProtection`; Bukkit's `E… |
| hook:player_trade | server | listen | — | A server player completed a villager or wandering trader trade. `entity_id` is the merchant network id. Server-side. |
| hook:player_unleash_entity | server | listen | — | A server player removed an entity's leash, after it was cleared. |
| hook:player_velocity | server | listen | — | A server applied `velocity` to a player, when syncing changed motion to that player's client. |
| hook:player_xp_change | server | cancel | — | A server player's experience points are about to change through `Player.giveExperiencePoints` (NeoForge's `PlayerXpEvent.XpChange`): an orb pickup after mending, an advancement reward, or `/… |
| hook:player_xp_level_change | server | cancel | — | A server player's level is about to change through `Player.giveExperienceLevels`: once per level gained or lost by points, and for the anvil, `/experience add ... levels` and `PlayerRef::giv… |

## Блоки — 37

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:block_break_progress_update | server | listen | — | A server guest's block-breaking animation changed to `progress` at `pos` (0 through 9). |
| hook:block_burn | server | cancel | — | On an authoritative server, fire is about to burn the block at `pos` away. Set `cancel` to keep that block. |
| hook:block_changed | server | listen | — | An authoritative server committed a changed state through `Level.setBlock`. The world contains `new`; block side effects and neighbour updates follow. |
| hook:block_cook | server | listen | — | A block finished cooking `item` into `result` at `pos`. |
| hook:block_damage_abort | server | listen | — | A server player stopped digging `pos` before the block broke, after the server cleared the dig and sent the block back to the client. The player's state is not swapped in. |
| hook:block_dispense_armor | server | listen | — | A dispenser equipped `item` on the first eligible `target` in front of its block at `pos`. `target` is `player`, `mob` or `armor_stand`. The equip, item consumption, sound and game event hav… |
| hook:block_drops | server | cancel | — | NeoForge's `BlockDropsEvent`: a block `state` broke at `pos` and `Block.dropResources` has built the item entities `drops` it will spawn, but nothing is in the world yet. `breaker` is the br… |
| hook:block_entity | both | replace | block_entity:block | Initial saved data for a declared block entity (`EntityBlock.newBlockEntity`), fired inside the write that creates it (`LevelChunk.setBlockState`), on a server and on a client of one. `state… |
| hook:block_entity_client_tick | client | listen | block_entity:entity | A client tick of this client's copy of the mod block entity at `pos` (`ClientLevel.tickBlockEntities`), when its `id` is yours and its block's state ticks on the client (`block_entity_client… |
| hook:block_entity_client_ticks | client | listen | block_entity:block | Whether block `block`'s block entity ticks on the client (`EntityBlock.getTicker` asked with the client level): set `ticks` when it is yours, and `block_entity_client_tick` runs for it once … |
| hook:block_entity_data_received | client | listen | block_entity:entity | The synchronized `tag` has been merged into this client's block entity. `source` distinguishes chunk data from a later update packet. Empty chunk compounds send no notice; empty update-packe… |
| hook:block_entity_on_load | both | listen | block_entity:id | The mod block entity `entity` has been added to its level, with saved data already applied, before its first tick (`IBlockEntityExtension.onLoad`). Fires once for each instance on both logic… |
| hook:block_entity_render_bounding_box | client | collect | block_entity:block | Where the mod block entity at `pos` draws, for culling (NeoForge's `getRenderBoundingBox`): `bounds` is min x, y, z then max x, y, z, in blocks from the block's lower north-west corner. It s… |
| hook:block_entity_submit | client | listen | block_entity:block | Draw the mod block entity at `pos`, of block `block` (`mymod:machine`), on this client: once a frame while it is in view (vanilla's `BlockEntityRenderer.submit`: within its view distance, 64… |
| hook:block_entity_tick | server | listen | block_entity:entity | A server tick of the block entity at `pos`, in vanilla's order among the others (`Level.tickBlockEntities`), when its `id` is yours: read and change its saved compound `nbt`, its item slots … |
| hook:block_entity_ticks | server | listen | block_entity:block | Whether block `block`'s block entity ticks (`EntityBlock.getTicker`): set `ticks` when it is yours. Asked for each of the block's states when a world opens. Set `ticks` to true to make it ti… |
| hook:block_entity_type_add_blocks | both | collect | — | Extend existing types' valid blocks (NeoForge `BlockEntityTypeAddBlocksEvent`). Fired after content declarations, before worlds load. `types` contains every registered type. Append `(type, b… |
| hook:block_entity_update_tag | server | replace | block_entity:entity | What clients get of the block entity at `pos` when its `id` is yours (`BlockEntity.getUpdateTag`): set `tag` to it, read from `entity` alone. Asked on the server whenever a chunk holding it … |
| hook:block_entity_view_distance | client | collect | block_entity:block | How far from the camera the mod block entity of block `block` draws, in blocks (vanilla's `BlockEntityRenderer.getViewDistance`): 64 unless a part answers. Set `distance` for your own block:… |
| hook:block_fade | server | cancel | — | A block at `pos` is about to fade from `from` to `to` because of melting or coral death. Set `cancel` to keep it. Server-side. |
| hook:block_failed_dispense | server | listen | — | A dispenser at `pos` failed to dispense `item`. Server-side. |
| hook:block_form | server | cancel | — | Precipitation is about to form ice or place or thicken snow at `pos`. `from` and `to` are block state IDs. Set `cancel` to keep the old state. Server-side. |
| hook:block_grow_feature | server | cancel | — | A sapling, azalea, mushroom or fungus at `pos` is about to grow into the configured `feature`, `None` when vanilla has none to place (a lone dark oak sapling). Set `cancel`, or `feature` to … |
| hook:block_highlight | client | cancel | — | Before an eligible targeted block's selection outline is built. Cancel skips only the default block highlight, after normal HUD and game-mode gates. |
| hook:block_ignite | server | cancel | — | On an authoritative server, fire is about to be placed at `pos` by flint and steel, a fire charge, lava, lightning or fire spread. Set `player` is the acting server player when there is one.… |
| hook:block_jump_factor | both | listen | block:state | The jump factor of a block state this part is attached to (`Block.getJumpFactor`, which `Entity.getBlockJumpFactor` reads for the player, the cube, the panda, the rabbit and every other livi… |
| hook:block_lock_check | server | cancel | — | A guest's block inventory lock check at `pos`. `locked` is the vanilla result and may be changed. The guest's state is not swapped in. |
| hook:block_path_type | server | replace | block:state | The optional classification of `event.state` at `event.pos` (`IBlockExtension.getBlockPathType`). Asked before every vanilla rule, including air and `is_pathfindable`. `Some` replaces the wh… |
| hook:block_receive_game | server | cancel | — | A sculk sensor or shrieker received a vibration for `event` at `pos`. Set `cancel` to suppress its response. Server-side. |
| hook:block_render_visibility | client | collect | block:state | Hides a block state from the mesher: set `event.hidden` and the state draws nothing, as if its blocks were air. Its neighbours' faces toward it show, it no longer hides what is behind it, an… |
| hook:block_screen_effect_draw | client | listen | — | Draw a block overlay a mod said it draws itself (`custom_draw` in `extract_block_screen_effect`), before vanilla's overlay of that kind, once a frame each. A canceled overlay is asked too. S… |
| hook:block_shear_entity | server | listen | — | A dispenser sheared `entity` of kind `kind` at the block in front of its own block at `pos`, after the shearing effects. Server-side. |
| hook:block_signal | server | listen | block:state | The redstone signal the block `state` at `pos` gives on its `face`, the side that touches the block reading it: `BlockState.getDirectSignal` when `direct` (what passes through a block it tou… |
| hook:block_speed_factor | both | listen | block:state | The speed factor of a block state this part is attached to (`Block.getSpeedFactor`, which `Entity.getBlockSpeedFactor` reads for the player, mobs, boats and minecarts where vanilla reads it)… |
| hook:block_spread | server | cancel | — | On an authoritative server, a fluid flows or fire spreads from `from` into `to` (`kind` is `fluid` or `fire`): `FlowingFluid.spreadTo`, and `FireBlock.tick` setting fire to `to` or burning i… |
| hook:block_step_on | server | listen | — | `Block.stepOn` for a mod block, on its authoritative server level. No self: the simulation owns the entity during this callback. |
| hook:block_tool_modification | both | cancel | — | A tool is about to transform a block. Cancel or replace the final state; `None` suppresses the transformation. The block's own `tool_modified_state` part answers first, and a block whose par… |

## Регистрация — 35

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:register_block_state_models | client | collect | — | The block-state definition types a mod adds (NeoForge's `RegisterBlockStateModels`, its `registerDefinition`): push each type id, `<mod id>:<path>`. Asked once at start on the client, before… |
| hook:register_block_tint_sources | client | listen | — | The tint sources of blocks (NeoForge's `RegisterColorHandlersEvent.BlockTintSources`, vanilla's `BlockColors.register`): `register(layers, blocks)`, and a model face with `tintindex` i is mu… |
| hook:register_cauldron_fluid_content | server | collect | — | Say which fluid, and how much, one of your cauldron blocks holds (NeoForge `RegisterCauldronFluidContentEvent`), so the fluid capability (`FLUIDS`) fills and drains it as it does vanilla's w… |
| hook:register_cauldron_interaction | both | listen | — | Register cauldron item interactions, by exact item or by item tag, on both sides before snapshot publication. Vanilla dye tags take precedence, then exact items, then item tags in registrati… |
| hook:register_client_commands | client | collect | — | The client's own commands (NeoForge's `RegisterClientCommandsEvent`), which `command` runs: push a `Command` per usage (`x <mode:word>`). Asked when a connection starts and again when the se… |
| hook:register_color_resolvers | client | listen | — | The colour resolvers block tints blend over the biomes around a block (NeoForge's `RegisterColorHandlersEvent.ColorResolvers`): `register(resolver)` adds the mod's own `BiomeColorResolver` a… |
| hook:register_commands | server | collect | — | The commands native mods add to the server's command tree: push yours. Asked whenever the server builds its command tree, as the reference loader's `Commands` does: when a world opens (a ded… |
| hook:register_configs | both | collect | — | The config files native mods keep (NeoForge's `registerConfig`): push yours, each of a kind, with the text written to `config/` when the file is missing. Asked by the window when the game st… |
| hook:register_debug_entries | client | collect | — | The F3 debug entries a mod adds (NeoForge's `RegisterDebugEntriesEvent`): push a `DebugEntry` per entry, its id `<mod id>:<path>` and the vanilla group its lines join. Asked once at start, o… |
| hook:register_debug_renderers | client | collect | — | The world-space debug renderers a mod has now (NeoForge's `RegisterDebugRenderersEvent`): push a `DebugRenderer` per renderer. Asked at each renderer list refresh, on the client. |
| hook:register_dimension_transition_screen | client | collect | — | Register loading screens once at client startup (NeoForge's `RegisterDimensionTransitionScreenEvent`). Conditional source/destination pairs take priority over incoming registrations, which t… |
| hook:register_enchantment_damage_effects | server | collect | — | Register namespaced enchantment damage value effects once before content loads. Custom nodes in `minecraft:damage`, including nested `minecraft:all_of`, resolve to these callbacks at load. U… |
| hook:register_entity_layers | client | listen | — | The layers a mod adds to living entity renderers (NeoForge's `EntityRenderersEvent.AddLayers`): `add(target, layer)`, and every living entity of the type, or every player of the player model… |
| hook:register_entity_renderers | client | listen | — | The code-defined renderers of entity types (NeoForge's `EntityRenderersEvent.RegisterRenderers`, `registerEntityRenderer`): `register(type, renderer)`, and every entity of the type `type` (`… |
| hook:register_entity_spectator_shaders | client | collect | — | Register the screen effect spectating an entity type puts on, once at client startup (NeoForge's `RegisterEntitySpectatorShadersEvent`), as vanilla's creeper, spider and enderman do. The fir… |
| hook:register_fluid_models | client | collect | — | The models of your world fluids (NeoForge's `RegisterFluidModelsEvent`): push a `mod_api::FluidModel` per fluid whose look doesn't say all of it. Its sprites are block atlas textures, baked … |
| hook:register_game_tests | server | listen | — | Register namespaced test functions before the world's test definitions load. Each function runs with a ServerHost once per attempt in the real test level. The runner retains ownership of ret… |
| hook:register_gui_layers | client | collect | — | The HUD layers a mod adds among vanilla's (NeoForge's `RegisterGuiLayersEvent`): push a `GuiLayer` per layer, its id `<mod id>:<path>` and its `GuiLayerPlacement`. Asked once at start, on th… |
| hook:register_item_models | client | collect | — | The item model node types a mod adds (NeoForge's `RegisterItemModelsEvent`): push each type id, `<mod id>:<path>`. Asked once at start on the client, before resources load. An item definitio… |
| hook:register_item_tint_sources | client | collect | — | The item tint sources a mod adds (NeoForge's `RegisterColorHandlersEvent.ItemTintSources`): push each id, `<mod id>:<path>`. Asked once at start on the client, before resources load. An entr… |
| hook:register_json_animation_types | client | collect | — | The animation targets and interpolations a mod adds for keyframe animation files to name (NeoForge's `RegisterJsonAnimationTypesEvent`): push each id, `<namespace>:<path>`, as a `JsonAnimati… |
| hook:register_layer_definitions | client | collect | — | Entity model layers built in code (NeoForge's `EntityRenderersEvent.RegisterLayerDefinitions`): push each one's id, `<mod id>:<model>#<layer>` as a `ModelLayerLocation` names it (`mymod:gole… |
| hook:register_load_conditions | server | collect | — | Register named conditions once at mod load, before server data admission. Each handler is a raw-JSON handler: it reads the condition's JSON value. Names must belong to the registering mod's … |
| hook:register_model_loaders | client | collect | — | The model loaders a mod adds (NeoForge's `ModelEvent.RegisterLoaders`): push each loader id, `<mod id>:<path>`. Asked once at start on the client, before resources load. A model whose `loade… |
| hook:register_particle_groups | client | collect | — | The render groups a mod's particles draw in (NeoForge's `RegisterParticleGroupsEvent`): push a `ParticleGroup` per group, its id `<mod id>:<path>`, how it blends and the particle types in it… |
| hook:register_particle_providers | client | listen | — | The code-defined particle providers of a mod's own particle types (NeoForge's `RegisterParticleProvidersEvent`): `register(name, provider)`, and every particle of the type `name` (`ParticleO… |
| hook:register_preset_editors | client | collect | — | Register client screens for world-preset keys once at startup. The first registration for a key wins. Invalid ids are refused. Unregistered presets retain their built-in editor, or their dis… |
| hook:register_range_select_item_model_property | client | collect | — | The numeric item model properties a mod adds (NeoForge's `RegisterRangeSelectItemModelPropertyEvent`): push each id, `<mod id>:<path>`. Asked once at start on the client, before resources lo… |
| hook:register_render_pipelines | client | collect | — | Register the mod's own render pipelines, once at client startup (NeoForge's `RegisterRenderPipelinesEvent`; 1.21.1 mods used `RegisterShadersEvent`): push a [`RenderPipeline`] for each into … |
| hook:register_runtime_sprites | client | collect | — | Collect static, mod-generated PNGs for the block and GUI atlases. Called at first client load and every resource reload, before textures are stitched. |
| hook:register_select_item_model_property | client | collect | — | The categorical item model properties a mod adds (NeoForge's `RegisterSelectItemModelPropertyEvent`): push each id, `<mod id>:<path>`. Asked once at start on the client, before resources loa… |
| hook:register_special_model_renderer | client | listen | — | The special item model types a mod draws (NeoForge's `RegisterSpecialModelRendererEvent`): `register(type, renderer)`, and every `minecraft:special` item model whose `model` object has the t… |
| hook:register_sprite_sources | client | collect | — | The atlas sprite source types a mod adds (NeoForge's `RegisterSpriteSourcesEvent`): push each type id, `<mod id>:<path>`. Asked once at start on the client, before resources load. An entry o… |
| hook:register_texture_atlases | client | collect | — | Declare atlases beside the game's (`RegisterTextureAtlasesEvent`), each with the atlas definition that lists its sprites. Called at first client load and every resource reload, before textur… |
| hook:register_villager_professions | server | collect | — | Declare villager professions once per mod load, before world admission. The engine resolves every reference atomically with the owning resource tables. Vanilla replacement and overlapping cu… |

## Сущности — 33

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:entity_break_door | server | listen | — | A mob broke the door at `pos`. |
| hook:entity_breed | server | listen | — | Two mobs completed a breeding action. `child` is absent when vanilla lays an egg instead of creating a baby. |
| hook:entity_change_block | server | listen | — | A mob changed a block at `pos`, after the new state was applied. |
| hook:entity_change_block_pre | server | cancel | — | A mob or a player is about to change the block at `pos`: a landing's trampling (farmland to dirt, a turtle egg breaking), before its neighbour updates and events. `player` is the player whos… |
| hook:entity_constructing | both | listen | — | A new entity is being made (NeoForge's `EntityEvent.EntityConstructing`, vanilla's `Entity.<init>`): `kind` is its type (`minecraft:zombie`, `minecraft:player` for a player) and `holder` hol… |
| hook:entity_drop_item | server | listen | — | A mob is about to drop `count` of `item` at `pos` (Bukkit's `EntityDropItemEvent`). |
| hook:entity_enter_block | server | listen | — | A bee entered the hive at `pos` and was stored there. |
| hook:entity_enter_love_mode | server | listen | — | A mob entered love mode after player interaction. `player` is the feeder when known. |
| hook:entity_entering_section | both | listen | — | `entity` moved from the 16x16x16 section `old_section` into `new_section` (NeoForge's `EntityEvent.EnteringSection`, vanilla's `EntitySectionStorage` callbacks on `Entity.setPosRaw`). Both a… |
| hook:entity_inside | server | collect | block:state | An entity's block sweep crossed a block state this part is attached to (`Block.entityInside`), and the part is told mid-sweep, where vanilla runs the block's own `entityInside`. `event.preci… |
| hook:entity_interact | both | replace | — | A player right-clicks, in the level `dimension` (a `&str`), the entity `entity` (`Entity.getId`) of type `kind` (`minecraft:cow`) with `hand` (`Hand::Main` or `Hand::Off`), holding `stack` (… |
| hook:entity_interact_specific | server | cancel | — | a right-click on an entity with the point clicked: `entity_interact_specific` hears the entity, its type, the held stack and the point clicked, measured from the entity's position, before `n… |
| hook:entity_invulnerability_check | both | listen | — | Decide whether an entity is invulnerable to this specific damage source (`Entity.isInvulnerableTo`). `original_invulnerability` is the vanilla answer and `invulnerable` starts with that valu… |
| hook:entity_join_level | server | cancel | — | An entity joins the server level `dimension` (NeoForge's `EntityJoinLevelEvent`): vanilla's `PersistentEntitySectionManager.addEntity`. `loaded_from_disk` is true for an entity coming back w… |
| hook:entity_leave_level | server | listen | — | An entity leaves the server level `dimension` (NeoForge's `EntityLeaveLevelEvent`): vanilla's `onTrackingEnd`, when it is removed for any reason (picked up, merged, despawned, burnt, blown u… |
| hook:entity_mob_griefing | server | listen | — | May `entity` change the world? (NeoForge's `EntityMobGriefingEvent`, `EventHooks.canEntityGrief`.) `can_grief` starts as the `mob_griefing` game rule; set it either way. Asked for a mob expl… |
| hook:entity_mount | server | cancel | — | An entity mounts or dismounts a vehicle (NeoForge's `EntityMountEvent`, posted from `Entity.startRiding` and `removeVehicle`): `entity` of type `kind` (`minecraft:player`, `minecraft:zombie`… |
| hook:entity_move | server | cancel | — | One physical `Entity.move` invocation (arismoko/horizon#2414, design arismoko/horizon#2308, the maintainer ruling of the same issue): the entity `entity` of `kind` (`minecraft:zombie`) is ab… |
| hook:entity_outline | client | listen | — | Whether an entity the client draws has the glowing outline, and in which colour (`Entity.isCurrentlyGlowing` and `getTeamColor`, what Fabric's and NeoForge's glowing and team colour override… |
| hook:entity_place | server | cancel | — | `BlockEvent.EntityPlaceEvent` (and `EntityMultiPlaceEvent`, which extends it): `placer` set the block `state` at `pos` against `placed_against`, before it is written. `placer` is the player … |
| hook:entity_portal | server | listen | — | A server entity finished its portal wait and is beginning to leave `dimension` through `pos`. The destination follows the portal rules. |
| hook:entity_pose_change | server | listen | — | A guest player's synchronized pose changed from `from` to `to`. |
| hook:entity_shoot_bow | server | listen | — | A player bow or crossbow launched an arrow with `force`, after the projectile entered the level. |
| hook:entity_size | both | collect | — | An entity's size was recalculated (NeoForge's `EntityEvent.Size`, vanilla's `Entity.refreshDimensions`): its pose changed to `pose`, it grew up, its `minecraft:scale` changed, or it is new. … |
| hook:entity_struck_by_lightning | server | cancel | — | A lightning bolt is about to hit `entity` (NeoForge's `EntityStruckByLightningEvent`, before `Entity.thunderHit`): once per bolt strike for each entity whose box meets the strike box (3 bloc… |
| hook:entity_tame | server | listen | — | A mob became tamed after its owner and persistent state were set. |
| hook:entity_teleport | server | listen | — | A server entity was moved by a same-level teleport command, after its position changed. `entity` is its network id; `from` and `to` are coordinates in `dimension`. This hook reports command … |
| hook:entity_tick_listened | server | collect | — | Whether a mod listens to `entity_tick_pre` and `entity_tick_post`: a mod that hooks them hooks this one too and sets `listened` (HEAD, `*listened = true`). Without it the game tells no entit… |
| hook:entity_tick_post | server | listen | — | The entity `entity` of type `kind` ticked in the server level `dimension` (NeoForge's `EntityTickEvent.Post`): for each entity `entity_tick_pre` let through, after it ticked, also one that d… |
| hook:entity_tick_pre | server | cancel | — | An entity of type `kind` (`minecraft:zombie`, `minecraft:item`) with ID `entity` is about to tick in the server level `dimension` (NeoForge's `EntityTickEvent.Pre`, posted around `Entity.com… |
| hook:entity_toggle_glide | server | listen | — | A guest's fall flying state changed on the server. The change has already been applied. |
| hook:entity_travel_to_dimension | server | cancel | — | `entity` is about to travel to the level `dimension` (NeoForge's `EntityTravelToDimensionEvent`), before anything of it moves: the entity is still where it is, in its own level. `cause` is w… |
| hook:entity_unleash | server | listen | — | A leashed mob's leash was removed, before any lead drop is handled (Bukkit's `EntityUnleashEvent`). |

## Живые сущности — 31

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:living_breathe | server | listen | — | An entity's breathing this tick (`LivingBreatheEvent`, posted from `LivingEntity.baseTick` every tick for a living entity with the generic air logic): `entity` is its ID and `kind` its type … |
| hook:living_change_target | server | cancel | — | A mob is about to change its target. `original_target` is the target requested by the game, or none when it is clearing the target. `new_target` starts as that value; a listener can redirect… |
| hook:living_conversion_post | server | listen | — | A mob converted into another type (NeoForge's `LivingConversionEvent.Post`): `converted` replaces `entity`. Fires after the finalized new mob joined the level and before the old mob is remov… |
| hook:living_conversion_pre | server | cancel | — | A mob is about to convert into another type (NeoForge's `LivingConversionEvent.Pre`, vanilla's `Mob.convertTo`): a zombie drowning, a piglin or hoglin in the Overworld, a tadpole growing, a … |
| hook:living_damage_post | server | listen | — | NeoForge's `LivingDamageEvent.Post`: entity `entity` of type `kind` has been hurt by the hit `container` describes, with its final values (health damage, the reductions, the post-attack invu… |
| hook:living_damage_pre | server | listen | — | NeoForge's `LivingDamageEvent.Pre`: `LivingEntity.actuallyHurt` of entity `entity` of type `kind` (`minecraft:player`, `minecraft:zombie`) by `source` (named as `native_living_incoming_damag… |
| hook:living_death | server | cancel | — | A mob or server player is about to die (NeoForge's `LivingDeathEvent`, vanilla's `LivingEntity.die`): its health has run out, and the loot, experience and death message have not run. `entity… |
| hook:living_death_message | server | collect | — | `living_death_message` is asked for the death message a tamed mob sends its owner (`TamableAnimal.die`), once the message is built and only when it would be sent (owner online, `show_death_m… |
| hook:living_death_post | server | listen | — | A mob or server player's death has finished (Fabric's `ServerLivingEntityEvents.AFTER_DEATH`, vanilla's `LivingEntity.die` at its `broadcastEntityEvent`): the loot, equipment and experience … |
| hook:living_destroy_block | server | cancel | — | A mob is about to destroy a block (NeoForge's `LivingDestroyBlockEvent`): a wither breaking blocks around it, a ravager breaking leaves, the ender dragon's wall check, an enderman picking a … |
| hook:living_drops | server | cancel | — | Not `loot_drops`: that is the loot-modifier step, which edits the stacks a table rolled (blocks, shearing, a mob's table). This hook fires once after it, on the entity's whole collected drop… |
| hook:living_drown | server | cancel | — | An entity that can't breathe and has no air (`LivingDrownEvent`, posted from `LivingEntity.baseTick`), with vanilla's answers as the defaults: it drowns at -20 air, for 2 damage and 8 bubble… |
| hook:living_entity_use_item_finish | both | listen | — | NeoForge's `LivingEntityUseItemEvent.Finish`: `entity`'s use of `stack` in `hand` ran its time (`LivingEntity.completeUsingItem`), `duration` the ticks left, always 0. `entity` is as in `liv… |
| hook:living_entity_use_item_start | both | cancel | — | NeoForge's `LivingEntityUseItemEvent.Start`: `entity` starts using `stack` in `hand` (`LivingEntity.startUsingItem`), for `duration` ticks (`use_duration`'s answer). `entity` is a mob's `Ent… |
| hook:living_entity_use_item_stop | both | cancel | — | NeoForge's `LivingEntityUseItemEvent.Stop`: `entity` lets go of `stack` in `hand` before its use ran its time (`LivingEntity.releaseUsingItem`: the use button let go, a screen opened), `dura… |
| hook:living_entity_use_item_tick | both | cancel | — | NeoForge's `LivingEntityUseItemEvent.Tick`: each tick `entity` uses `stack` in `hand`, where `LivingEntity.updatingUsingItem` starts, `duration` the ticks left. `entity` is as in `living_ent… |
| hook:living_equipment_change | server | listen | — | A mob's, an armor stand's or a player's equipment slot took a different stack (NeoForge's `LivingEquipmentChangeEvent`, posted in `LivingEntity.collectEquipmentChanges`): `entity` is its ID … |
| hook:living_equipment_listened | server | collect | — | No longer needed: the game reads every mob's and connected player's equipment each tick, and tells `living_equipment_change`, whenever an enabled mod subscribes to that hook. A mod that stil… |
| hook:living_experience_drop | server | cancel | — | A dying mob or player `entity` of `kind` is about to drop `original` points of experience; the vanilla conditions have been checked. `attacking_player` is the player who last hurt it, if any… |
| hook:living_fall | both | cancel | — | A living entity is about to handle a fall (`LivingFallEvent`). Mods may change the distance and damage multiplier, or cancel fall handling. It is given the loop `context` of the side that ti… |
| hook:living_flying_speed | both | listen | — | A living entity's airborne acceleration (`LivingEntity.getFlyingSpeed`) is about to be used by its travel. `entity` is its id and `kind` its type; a mod may change `speed`. Fires on both sid… |
| hook:living_get_projectile | both | collect | — | `LivingEntity.getProjectile(weapon)` (NeoForge's `LivingGetProjectileEvent`) for a player (`player` and `name`) or a mob (`entity`, `kind`): a skeleton or illusioner's shot, or the crossbow … |
| hook:living_heal | both | cancel | — | A living entity is about to heal. Mods may change the amount or cancel. `entity` identifies the affected entity. It is given the loop `context` of the side that ticks the entity (its registr… |
| hook:living_incoming_damage | server | cancel | — | NeoForge's `LivingIncomingDamageEvent`: `LivingEntity.hurtServer`, past its guards (an invulnerable or dead entity, fire on a fire-resistant one), is about to hurt entity `entity` of type `k… |
| hook:living_jump | both | listen | — | A living entity jumped (`LivingEvent.LivingJumpEvent`). It is given the loop `context` of the side that ticks the entity (its registries, settings and mod list); it fires inside the tick's o… |
| hook:living_jump_power | both | listen | — | A living entity's jump power (`LivingEntity.getJumpPower`: jump strength attribute, block jump factor and Jump Boost) is about to be used by `jumpFromGround`. `entity` is its id and `kind` i… |
| hook:living_knockback | server | cancel | — | NeoForge's `LivingKnockBackEvent`: `LivingEntity.knockback` is about to push entity `entity` of type `kind` (`minecraft:zombie`, `minecraft:player`) `strength` away from the direction (`x`, … |
| hook:living_shield_block | server | listen | — | NeoForge's `LivingShieldBlockEvent`: entity `entity` of type `kind` (`minecraft:player`, `minecraft:zombie`) is hit for `damage` from `source` (its type and entities, as `native_living_incom… |
| hook:living_speed | both | listen | — | A living entity's movement speed (`LivingEntity.getSpeed`) is about to drive its travel on the ground and through fluids. `entity` is its id and `kind` its type; a mod may change `speed`. Fi… |
| hook:living_use_totem | server | cancel | — | NeoForge's `LivingUseTotemEvent`: a killing blow on entity `entity` of type `kind` from `source` (named as `native_living_incoming_damage` names it) would be taken by the `death_protection` … |
| hook:living_visibility | server | listen | — | How visible `entity` is to `looking` (NeoForge's `LivingVisibilityEvent`, last in `LivingEntity.getVisibilityPercent`): the range a mob's targeting check sees it from is scaled by `visibilit… |

## Экраны — 31

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:screen | both | replace | block_entity:block | A menu opens on this client for block `block`, a mod's: set `screen` when the block is yours, to lay its screen out (`screen_draw` draws it). The server asks it too: a slot it hides is not i… |
| hook:screen_char_typed_post | client | cancel | — | A typed character that no text box took (`ScreenEvent.CharacterTyped.Post`, vanilla's `Screen.charTyped` returning false), once per printable character that `screen_char_typed_pre` let throu… |
| hook:screen_char_typed_pre | client | cancel | — | A character was typed at the open screen (`ScreenEvent.CharacterTyped.Pre`, vanilla's `Screen.charTyped`): `screen` is the screen it is, `c` the character, `modifiers` GLFW's bits (shift 1, … |
| hook:screen_click | client | replace | block_entity:block | A left or right (`right`) press at `at` (GUI pixels from the screen's top left, so outside it too) on block `block`'s screen, a mod's, over no slot: set `button` to a menu button id when it … |
| hook:screen_closing | client | listen | — | The `screen` that was open is being replaced (`ScreenEvent.Closing`), after `screen_opening` let it. |
| hook:screen_draw | client | listen | block_entity:block | Draw block `block`'s screen at `origin` (its top left, GUI pixels), over a plain panel with its slots' frames and under the items and labels, from the menu's data slots `data` (the block ent… |
| hook:screen_exclusion_areas | client | collect | — | The hook `native_screen_exclusion` asks: a mod adds the rectangles it draws over `screen` (a side panel, a button column) to `areas`, in GUI pixels, `[x, y, width, height]`. NeoForge has no … |
| hook:screen_init_post | client | listen | — | A screen was observed opening or changing rectangle, at most once per frame (`ScreenEvent.Init.Post`). |
| hook:screen_key_pressed_post | client | cancel | — | A key press that no screen took (`ScreenEvent.KeyPressed.Post`, vanilla's `Screen.keyPressed` returning false): `key`, `repeat` and `modifiers` as in `screen_key_pressed_pre`. Set `canceled`… |
| hook:screen_key_pressed_pre | client | cancel | — | A key went down over the open screen (`ScreenEvent.KeyPressed.Pre`, vanilla's `Screen.keyPressed`): `screen` is the screen it is, `key` vanilla's name for the key (`key.keyboard.e`) вЂ” a ke… |
| hook:screen_key_released_post | client | cancel | — | A key release that no screen took (`ScreenEvent.KeyReleased.Post`, vanilla's `Screen.keyReleased` returning false): `key` and `modifiers` as in `screen_key_released_pre`. Set `canceled` and … |
| hook:screen_key_released_pre | client | cancel | — | Before an open screen handles a named key's release (same screen gate as key presses). Cancel bypasses screen handling; physical keys and mapped keyboard hold/toggle state release. |
| hook:screen_mouse_button_pressed_post | client | listen | — | A mouse button went down over the open screen and the screen has handled it (`ScreenEvent.MouseButtonPressed.Post`, vanilla's `Screen.mouseClicked` returning): `screen`, `button` and `modifi… |
| hook:screen_mouse_button_pressed_pre | client | cancel | — | A mouse button went down over the open screen (`ScreenEvent.MouseButtonPressed.Pre`, vanilla's `Screen.mouseClicked`): `screen` is the screen it is, `screen.mouse` where the pointer is (so t… |
| hook:screen_mouse_button_released_post | client | listen | — | A mouse button went up over the open screen and the screen has handled it (`ScreenEvent.MouseButtonReleased.Post`, vanilla's `Screen.mouseReleased` returning), with the fields of `screen_mou… |
| hook:screen_mouse_button_released_pre | client | cancel | — | A mouse button went up over the open screen (`ScreenEvent.MouseButtonReleased.Pre`, vanilla's `Screen.mouseReleased`), with the same `screen`, `button` and `modifiers` as `screen_mouse_butto… |
| hook:screen_mouse_dragged_post | client | listen | — | A held-button pointer movement has gone through the open screen's drag handlers (`ScreenEvent.MouseDragged.Post`, vanilla's `Screen.mouseDragged`): `button`, `delta` (GUI pixels, `screen.mou… |
| hook:screen_mouse_dragged_pre | client | cancel | — | Before a real held-button movement reaches screen drag handlers. `screen.mouse` is the current GUI position; `delta` is its GUI-space movement. Cancel keeps the new cursor position but skips… |
| hook:screen_mouse_scrolled_post | client | listen | — | The wheel turned over the open screen and the screen's scroll handlers have run (`ScreenEvent.MouseScrolled.Post`, vanilla's `Screen.mouseScrolled`): `scroll` and `modifiers` as in `screen_m… |
| hook:screen_mouse_scrolled_pre | client | cancel | — | The wheel turned over the open screen (`ScreenEvent.MouseScrolled.Pre`, vanilla's `Screen.mouseScrolled`): `screen` is the screen it is, `screen.mouse` where the pointer is (so there is no p… |
| hook:screen_opening | client | replace | — | `Gui.setScreen` is about to replace the `current` screen with `new` (`ScreenEvent.Opening`; the screen `playing` is none: vanilla's null). Answer `ScreenOpening::Cancel` to keep the current … |
| hook:screen_preedit_post | client | listen | — | After a screen's preedit handler (`ScreenEvent.Preedit.Post`) and only when no text field took the composition (the handler returned false: vanilla's focused field takes it, so this is a pre… |
| hook:screen_preedit_pre | client | cancel | — | Before a screen's preedit handler (`ScreenEvent.Preedit.Pre`, vanilla's `GuiEventListener.preeditUpdated`): the input method is composing `full_text` (empty when the composition ended), with… |
| hook:screen_render_background | client | listen | — | The open screen is about to draw its contents (`ScreenEvent.Render.Background`, after vanilla's `renderBackground` and before `render`): draw here for what must sit under the screen's widget… |
| hook:screen_render_foreground | client | listen | — | The open screen has drawn its contents (`ScreenEvent.Render.Foreground`, vanilla's point before the deferred tooltips and the preedit overlay). Not cancellable. Tooltips, the dragged stack a… |
| hook:screen_render_inventory_mob_effects | client | cancel | — | Ahead of the effect panels beside the survival and creative inventories (`ScreenEvent.RenderInventoryMobEffects`, vanilla's `EffectsInInventory.extractRenderState`): `available_space` is the… |
| hook:screen_render_post | client | listen | — | The open screen has drawn itself and its tooltips (`Screen.extractRenderStateWithTooltipAndSubtitles`, the point of `ScreenEvent.Render.Post`): draw over it with `native_fill`, `native_sprit… |
| hook:screen_render_pre | client | cancel | — | Before the open screen draws itself (`ScreenEvent.Render.Pre`, vanilla's `Screen.renderWithTooltips`): draw to put something under it, or set `canceled` and the screen is not drawn, and neit… |
| hook:screen_room | client | collect | — | Room for a mod's own panel right of the open container screen's window, in GUI pixels: `right` starts at 0; raise it to the width your panel takes beside the window, its gap included, and le… |
| hook:screen_tooltip | client | collect | block_entity:block | The tooltip at `at` (as in `screen_click`) on block `block`'s screen, a mod's, over no item: push its lines when it is over something of yours. Legacy colour codes (В§) work. |
| hook:screen_transparent_background | client | cancel | — | `Screen.extractTransparentBackground`: draws the translucent dark background behind an in-game screen (inventory, container, creative, book, sign, editor). Set `canceled` (or return `Flow::C… |

## Клиент — 24

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:client_attack_target | client | cancel | — | Before a client's ordinary melee click attacks entities (not a spear jab), after the interaction-key cancellation hook. `targets` starts with the crosshair entity, if any. Replace, clear or … |
| hook:client_chat | client | cancel | — | NeoForge's `ClientChatEvent`: a client is about to send `message`. `original_message` is immutable; change `message` or set `cancel` to prevent sending. |
| hook:client_chat_received | client | cancel | — | NeoForge's `ClientChatReceivedEvent`: a chat line from the server is about to show, once Chat Delay lets it through. `system` is a system message (`ClientChatReceivedEvent.System`), shown in… |
| hook:client_chunk_load | client | listen | — | Chunk `chunk` (`[x, z]`, in chunks) of `dimension` came into this client's level from the server (NeoForge's `ChunkEvent.Load` on the client, whose `isNewChunk` is always false there): once … |
| hook:client_chunk_unload | client | listen | — | Chunk `chunk` (`[x, z]`, in chunks) of `dimension` is leaving this client's level (NeoForge's `ChunkEvent.Unload` on the client): once per resident column, with its blocks still there, just … |
| hook:client_disconnecting | client | listen | — | Before an actual connection is discarded, not on a dimension change. |
| hook:client_information_updated | server | listen | — | NeoForge's `ClientInformationUpdatedEvent`: a server player's client sent new client information (language, view distance, chat, skin parts, main hand, filtering, listing, particles) in play… |
| hook:client_level_load | client | listen | — | The client made a new level for `dimension` (NeoForge's `LevelEvent.Load` from the `ClientLevel` constructor): on joining a server, single player's own included, and on changing dimension. I… |
| hook:client_level_unload | client | listen | — | The client dropped its level for `dimension` (`LevelEvent.Unload` from `Minecraft.setLevel` and `disconnect`): replaced by another dimension's, or on leaving the server. Once for each `clien… |
| hook:client_mining_predict | client | cancel | — | Veto a predicted client dig after the interaction mapping and vanilla eligibility checks. Auto-tool and mining overlay mods can use this instead of a mining prediction mixin. The snapshot is… |
| hook:client_packet | client | listen | — | A play packet from the server reached the window's game, decoded, just before the game handles it (`Connection.genericsFtw` handing it to `ClientPacketListener`): every packet of the play ph… |
| hook:client_packet_send | client | cancel | — | A play packet the window's game is about to send to the server (`Connection.send`): every packet of the play phase it sends, in the order it sends them, the selected slot that goes out befor… |
| hook:client_pause_change_post | client | listen | — | NeoForge's `ClientPauseChangeEvent.Post`: the pause state changed. |
| hook:client_pause_change_pre | client | cancel | — | NeoForge's `ClientPauseChangeEvent.Pre`: cancel a proposed pause change. |
| hook:client_player_change_game_type | client | listen | — | NeoForge's `ClientPlayerChangeGameTypeEvent`: observe the local player info game type change. |
| hook:client_player_clone | client | listen | — | After the client replaces its player on respawn or dimension change (NeoForge's `ClientPlayerNetworkEvent.Clone`). Client-side. |
| hook:client_player_logging_in | client | listen | — | The client accepted a play login and initialized its level and player identity (NeoForge's `ClientPlayerNetworkEvent.LoggingIn`). `player_id` is the server's entity ID. Client-side, once per… |
| hook:client_player_logging_out | client | listen | — | Before client disconnect teardown (NeoForge's `ClientPlayerNetworkEvent.LoggingOut`). The player may be absent. Client-side. |
| hook:client_resources_reloaded | client | listen | — | Render-thread notification after a resource-pack reload has applied successfully. Atlas, models, renderer and client caches already refer to the new resources. Selection/F3+T and server-pack… |
| hook:client_setup | client | listen | — | NeoForge's `FMLClientSetupEvent`: the client has started. It fires once per game process, on the render thread, after the first client load has applied (the atlas, models and every client re… |
| hook:client_stopped | client | listen | — | The client has finished shutting down, after `client_stopping`. Fires once on the render thread for an orderly client exit, not for a dedicated server or a splitscreen guest. NeoForge's `Cli… |
| hook:client_stopping | client | listen | — | The client is closing: it fires once per game process, on the render thread, when the game shuts down, after the world the player was in is left and saved, while the game still holds its set… |
| hook:client_tick_post | client | listen | — | Once every client tick, paused or not and on the title screen too, after the window's tick ran (NeoForge's `ClientTickEvent.Post`): the window's `Game` only, so not on a server's own tick (`… |
| hook:client_tick_pre | client | listen | — | Once every client tick, paused or not and on the title screen too, before the window's tick runs (NeoForge's `ClientTickEvent.Pre`): the window's `Game` only, so not on a server's own tick (… |

## Предметы — 23

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:item_after_vertical_collision | both | cancel | block:state | `native_item_after_vertical_collision` lends a dropped item's active stack after vertical collision response, before block effects, merging and pickup. The block is the one selected by the l… |
| hook:item_attribute_modifier | both | listen | — | `ItemAttributeModifierEvent`: the attribute modifiers `stack` grants (`ItemStack.getAttributeModifiers`), starting from its own `minecraft:attribute_modifiers` or its item's. Add, replace or… |
| hook:item_bar | client | listen | item:stack | The small bar `GuiGraphicsExtractor.itemDecorations` draws under an item, wherever the game shows one: `bar` arrives holding vanilla's value (the damage bar, or a bundle's fullness already a… |
| hook:item_consumption_teleport | server | cancel | — | A server player or fox that ate chorus fruit (or another item with the `teleport_randomly` consume effect) is about to try a random spot (NeoForge's `EntityTeleportEvent.ItemConsumption`, va… |
| hook:item_crafted | server | listen | — | A player took a crafting grid's result (`ResultSlot.onTake`, NeoForge's `PlayerEvent.ItemCraftedEvent`): `player` is the player's uuid, `recipe` the recipe the grid matched (`minecraft:oak_p… |
| hook:item_decorations | client | listen | item:stack | Append an item's custom decorations after its default bar, cooldown and count. Coordinates are the icon's top-left in GUI units, as the batch takes them; no item translation is active. Runs … |
| hook:item_despawn | server | listen | — | A dropped item entity reached its 6000-tick lifetime and is about to be removed (Bukkit's `ItemDespawnEvent`). |
| hook:item_expire | server | listen | — | A dropped item reaches its lifetime on the server (`ItemEntity.tick`, NeoForge's `ItemExpireEvent`). Every mod may set or add to `extra_life`, in ticks, which starts at zero; a positive tota… |
| hook:item_fished | server | collect | — | A server player `player` (UUID) and `player_entity_id` reels in a catch: `ItemFishedEvent` in `FishingHook.retrieve`, after fishing loot and its modifiers roll. `fished` holds the bobber's i… |
| hook:item_interact_mob | both | replace | item:stack | `ItemStack.interactLivingEntity`: after ordinary entity interactions pass, for an alive native Mob and a nonempty stack in `hand`. Both logical sides answer independently. A consuming client… |
| hook:item_model_property | client | listen | — | Client-side evaluation of a mod's namespaced conditional item model property. Set value only for a property your mod owns; unhandled properties stay false. The owned stack snapshot is the on… |
| hook:item_model_range_property | client | listen | — | Client-side value of a numeric item model property a mod registered (`register_range_select_item_model_property`), asked each time a `minecraft:range_dispatch` on it picks a branch. Set valu… |
| hook:item_model_select_property | client | listen | — | Client-side value of a categorical item model property a mod registered (`register_select_item_model_property`), asked each time a `minecraft:select` on it picks a case. Set value only for a… |
| hook:item_model_update | client | listen | — | A node of a type a mod registered (`register_item_models`, vanilla's `ItemModel.update`) is resolved for a stack, in hand, in a screen or on the ground: push the names of the node's `models`… |
| hook:item_picked_up | server | listen | — | `player` touches the ground item entity `item` (`ItemEntity.playerTouch`), before its pickup delay and target are checked: it is asked on every tick the two touch, even while the item can't … |
| hook:item_picked_up_partial | server | listen | — | `player` picked up part of a ground stack (`ItemEntity.playerTouch`, right after `Inventory.add` took some of it and left the rest). `original` is a copy of the stack as it lay before the pi… |
| hook:item_picked_up_post | server | listen | — | `player` picked up the whole stack of the ground item entity `item` (`ItemEntity.playerTouch`, right after `Inventory.add` took all of it), the entity `item_picked_up` named. `original` is a… |
| hook:item_smelted | server | listen | — | `FurnaceResultSlot.checkTakeAchievements` ran for a server player at a furnace, blast furnace or smoker's result slot: `player` is their UUID and `player_entity_id` their network id; `stack`… |
| hook:item_spawn | server | listen | — | A dropped item entity was successfully added to the server level. |
| hook:item_stacked_on_other | both | cancel | — | NeoForge's `ItemStackedOnOtherEvent`, before either item override. It runs inside a pickup click. Answer from the arguments and `context` alone, and fast: `context` holds the side, the regis… |
| hook:item_tint_source | client | listen | — | Client-side colour of an item tint source a mod registered (`register_item_tint_sources`, vanilla's `ItemTintSource.calculate`), asked for each entry on it each time the item is resolved, in… |
| hook:item_tooltip | client | listen | — | `ItemTooltipEvent`: the whole tooltip of `stack` (`ItemStack.getTooltipLines`), once its name, the item's own lines, the components' lines, the advanced lines and the operator warning are in… |
| hook:item_toss | server | cancel | — | `ItemTossEvent`: `player` tosses the item entity `item` (`Player.drop`: the drop key, a menu's throw, what no longer fits in the inventory), not what scatters when they die. The entity is ma… |

## Рендер — 18

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:render_arm | client | cancel | — | Before this window's player's first-person `left` or right arm is drawn (`RenderArmEvent`, in `renderPlayerArm` and `renderMapHand`): the empty main hand's arm, and the arms under a held map… |
| hook:render_fog | client | listen | — | Final world fog, after the computed color hook, ordinary calculations and Horizon's fog option, before upload. Title panoramas skip it. Invalid color or distance values retain the original w… |
| hook:render_frame_post | client | listen | — | Once a frame, in a world or not, right after the frame was rendered (NeoForge's `RenderFrameEvent.Post`). `elapsed` is the frame's time. It fires for a frame that was skipped too; `flip_fram… |
| hook:render_frame_pre | client | listen | — | Once a frame, in a world or not, after Horizon's extras and just before the frame is rendered (NeoForge's `RenderFrameEvent.Pre`). `elapsed` is the frame's time. `world_partial_tick` is the … |
| hook:render_gui_post | client | listen | — | The HUD (not drawn under F1), after the minimap (NeoForge's `RenderGuiEvent.Post`): place a box with `corners.place` (boxes stack away from their edge) and draw it with `native_fill` and `na… |
| hook:render_gui_pre | client | cancel | — | Before the in-world HUD is drawn (NeoForge's `RenderGuiEvent.Pre`): return `Flow::Cancel` and none of it is, as under F1: no vanilla layer (and so no `gui_layer_pre` or `gui_layer_post`), no… |
| hook:render_hand | client | cancel | — | Before one first-person hand of this window's player is drawn (`RenderHandEvent`, client): a hand that holds an item or a map, the empty main hand's arm, and the empty off hand, where vanill… |
| hook:render_item_in_frame | client | cancel | — | Before a visible item frame's item or map is drawn. Cancel hides the item, not the frame. |
| hook:render_level_stage | client | listen | — | Draw world geometry at one stage of a world view (NeoForge 26.3's `RenderLevelStageEvent`), asked for each `RenderLevelStage` in frame order. `draw` is the view's `WorldDrawContext` and shar… |
| hook:render_living_post | client | listen | — | After a living entity is drawn (NeoForge's `RenderLivingEvent.Post`): once a frame for each mob and player in view whose `render_living_pre` wasn't canceled, after its model, its vanilla lay… |
| hook:render_living_pre | client | cancel | — | Before a living entity is drawn (NeoForge's `RenderLivingEvent.Pre`): once a frame for each mob and player in view (one the frame culls is not asked), before its pose, model and layers. `ent… |
| hook:render_name_tag | client | listen | — | Name tag visibility and optional replacement text. |
| hook:render_needs | client | collect | — | Asked as a frame is built and drawn: set what your mod needs in `RenderNeeds`, including entity runs and the world's depth without a shader pack. |
| hook:render_player_post | client | listen | — | After a player is drawn (NeoForge's `RenderPlayerEvent.Post`): once a frame for each player whose `render_player_pre` wasn't canceled, after its `render_living_post`, or right after its `ren… |
| hook:render_player_pre | client | cancel | — | Before a player is drawn (NeoForge's `RenderPlayerEvent.Pre`): once a frame for each other player in view and for this window's player in third person (and F5 front view), before its `render… |
| hook:render_tooltip_gather_components | client | cancel | — | `RenderTooltipEvent.GatherComponents`: the elements of `stack`'s tooltip (`ItemStack.getTooltipLines` as text lines, then the image component its item's `tooltip_component` part answered), o… |
| hook:render_tooltip_pre | client | cancel | — | `RenderTooltipEvent.Pre`: a tooltip, laid out and about to be placed and drawn. `place` holds the point it hangs from in GUI pixels (the cursor, or the point the screen gives it), before the… |
| hook:render_tooltip_texture | client | listen | — | `RenderTooltipEvent.Texture`: the look of a tooltip box about to be drawn. Set `texture` to a tooltip style (`<namespace>:<name>`) and the box draws as vanilla draws a `tooltip_style`: the G… |

## Проверки can_* — 17

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:can_be_connected_to | server | replace | block:state | On an authoritative server, whether the block `state` at `pos` lets the fence, wall, or iron bars or pane `connector` beside it connect to it (`IBlockExtension.canBeConnectedTo`): the block … |
| hook:can_be_hydrated | server | replace | block:state | Whether `fluid` at `fluid_pos` waters the farmland this part is attached to, the block `state` at `pos` (`IBlockExtension.canBeHydrated`): set `hydrates` to `Some(true)` or `Some(false)`, or… |
| hook:can_continue_sleeping | server | replace | — | `CanContinueSleepingEvent`: a sleeping living entity's check that it may go on sleeping, run each tick for a server player the dead and health checks would not already wake, and for a sleepi… |
| hook:can_drop_from_explosion | server | replace | block:state | On an authoritative server, whether the block `state` at `pos`, destroyed by `explosion`, drops (`IBlockExtension.canDropFromExplosion`), asked where `BlockBehaviour.onExplosionHit` asks `Bl… |
| hook:can_eat | both | replace | — | `Player.canEat` for `stack`, from `Consumable.canConsume` when eating starts and block interaction eligibility for cake and candle cake. For cake, `stack` is the held stack (None for an empt… |
| hook:can_entity_destroy | server | replace | block:state | On an authoritative server, whether `entity` may destroy the block `state` at `pos` (`IBlockExtension.canEntityDestroy`), asked where vanilla asks its per-block rule: the wither's block brea… |
| hook:can_equip | both | listen | item:stack | NeoForge's `IItemExtension.canEquip`: may `stack` go into the equipment slot `slot` of the living entity `entity`, of type `kind` (`minecraft:player`)? `slot` is an `EquipmentSlot` name: `he… |
| hook:can_fit_inside_container_items | both | listen | item:stack | NeoForge's `IItemExtension.canFitInsideContainerItems`: may `stack` go inside an item that holds items? `fits` arrives with vanilla's answer (`Item.canFitInsideContainerItems`): every stack … |
| hook:can_grindstone_repair | both | listen | item:stack | NeoForge's `IItemExtension.canGrindstoneRepair`: does the grindstone repair `stack` as it repairs a damageable item? `can_repair` arrives with vanilla's answer, whether the stack is damageab… |
| hook:can_harvest_block | both | collect | block:state | Whether the player `player`'s tool harvests the block `state` at `pos` (`IBlockExtension.canHarvestBlock`, what `Player.hasCorrectToolForDrops` asks of the block). `can_harvest` starts with … |
| hook:can_perform_action | both | listen | item:stack | NeoForge's `IItemExtension.canPerformAction`: can `stack` perform the item ability `ability`, a plain, case-sensitive name such as `shield_block`, `shears_harvest` or `shears_carve` (a mod's… |
| hook:can_player_sleep | server | listen | — | A server player tries to sleep in the bed whose head is at `pos` (NeoForge's `CanPlayerSleepEvent`, vanilla's `ServerPlayer.startSleepInBed`). `problem` is what vanilla found, first problem … |
| hook:can_stick_to | server | collect | block:state | Whether the block state this part is attached to sticks to `other`, the state beside it (`IBlockExtension.canStickTo`): set `sticks` to decide. `sticks` starts with vanilla's answer: false f… |
| hook:can_survive | server | replace | block:state | On an authoritative server, `BlockState.canSurvive` for `state` at `pos` (`BlockBehaviour.canSurvive`), before the block answers it: as it is placed (`BlockItem.canPlace`), from a shape upda… |
| hook:can_survive_v2 | server | replace | block:state | `can_survive` again, for the world generation of the server: while a feature places `state` at `pos`, its parts answer `survives` here, as they answer `survives` in the live game. Answer onl… |
| hook:can_sustain_plant | server | replace | block:ground | On an authoritative server, `IBlockExtension.canSustainPlant` for the soil `ground` at `ground_pos` and the plant `state` above it, asked before the plant answers its own `mayPlaceOn` (`may_… |
| hook:can_sustain_plant_v2 | server | replace | block:ground | `can_sustain_plant` again, for the world generation of the server: while a feature places the plant `state` on the soil `ground` at `ground_pos`, the soil's parts answer `sustains` here. Ask… |

## События on_* — 17

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:on_block_exploded | server | listen | block:state | An explosion destroys this block, before removal and while its live block entity is readable. Writes are allowed; the engine still replaces the cell with air afterwards, including a replacem… |
| hook:on_block_placed_by | server | listen | item:stack | `BlockItemExtension.onBlockPlacedBy`: this item's block has been placed, its final block state and stack block-entity data applied, and `Block.setPlacedBy` completed (including companion blo… |
| hook:on_block_state_change | both | listen | block:state | A write through `Level.setBlock` held and the block at `pos` changed from `old` to `new` (`IBlockExtension.onBlockStateChange`), heard at the end of the write, where vanilla runs `updatePOIO… |
| hook:on_caught_fire | server | listen | block:state | On an authoritative server, a neighbour of fire passed its burn roll. `state` is still at `pos`; `face` points toward the fire. The spread, burn and (when replacing with fire) ignite cancel … |
| hook:on_chunk_unloaded | both | listen | block_entity:entity | The chunk holding this mod block entity is unloading (`IBlockEntityExtension.onChunkUnloaded`): told once for each of its mod block entities, on each side that holds a copy of it, before the… |
| hook:on_destroyed_by_player | server | replace | block:state | A player removes the block `state` at `pos` (`IBlockExtension.onDestroyedByPlayer`, where `ServerPlayerGameMode.destroyBlock` runs `playerWillDestroy` and removes the block), with `tool`, th… |
| hook:on_destroyed_by_push_reaction | server | listen | block:state | On an authoritative server, a piston's move destroys the block `state` at `pos` (`IBlockExtension.onDestroyedByPushReaction`), `direction` the way the blocks move and `fluid` the fluid state… |
| hook:on_dropped_by_player | server | cancel | item:stack | `IItemExtension.onDroppedByPlayer`: `player` (the acting player's handle) pressed the drop key on `stack`, the whole selected stack before anything leaves it; `all` is true when the whole st… |
| hook:on_effect_added | server | listen | — | `MobEffect.onEffectAdded`: `LivingEntity.addEffect` gave `entity` (as in `native_apply_effect_tick`) the content mod's effect `effect`, which it didn't have. Server-side. |
| hook:on_entity_item_update | server | cancel | item:stack | `IItemExtension.onEntityItemUpdate`: each tick of a dropped item entity holding `stack`, before the entity's own tick (`ItemEntity.tick`: its fluids, movement, pickup delay, merging and life… |
| hook:on_entity_swing | both | cancel | item:stack | `IItemExtension.onEntitySwing`: the player in place (`entity`, its `Entity.getId` when known) is about to swing `stack` in `hand`: where `LivingEntity.swing` starts, for an attack, a use or … |
| hook:on_equip | server | listen | — | A player's equipment slot `slot` (`head`, `chest`, `legs`, `feet`, `offhand`, and `mainhand` on a swap of the hands or `/item`) took a different item, `new` (none when it was emptied): `Livi… |
| hook:on_item_use_first | server | replace | item:stack | `IItemExtension.onItemUseFirst`: the held item's first say on a click on a block, on the server for each player, after `use_item_on_block` (`ItemBeforeBlock`) let it through and before the b… |
| hook:on_left_click_entity | server | cancel | item:stack | `IItemExtension.onLeftClickEntity`: `player` (the acting player's UUID), holding `stack` in the main hand, is about to attack the entity `entity` (`Entity.getId`) of type `kind` (`minecraft:… |
| hook:on_neighbor_change | server | listen | block:state | A neighbouring block entity changed, was created or removed. Vanilla comparator processing runs first. |
| hook:on_tree_grow | server | replace | block:state | A trunk placer is about to place the block under its trunk at `pos`, where the soil `state` this part is attached to stands (`IBlockExtension.onTreeGrow`, asked from `TrunkPlacer.placeBelowT… |
| hook:on_use_tick | both | listen | item:stack | `Item.onUseTick` of `stack`, used by `entity` with `remaining` ticks left, always above 0: what a mod's own item does each tick it is used (cook, charge, drain). It comes where `ItemStack.on… |

## Проверки is_* — 13

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:is_bonemeal_success | server | collect | block:state | `BonemealableBlock.isBonemealSuccess` for a block that answered `is_valid_bonemeal_target`, after it did: set `success` to grow it this time. Vanilla draws the level's random here (`isBoneme… |
| hook:is_combine_repairable | both | listen | item:stack | NeoForge's `IItemExtension.isCombineRepairable`: may two of `stack`'s item be combined in a crafting grid to repair it (`RepairItemRecipe.canCombine`)? `repairable` arrives with vanilla's an… |
| hook:is_fertile | server | collect | block:state | Whether the soil this part is attached to, the block `state` at `pos` under a growing crop, counts as moist (`IBlockExtension.isFertile`): set `fertile` to decide. `fertile` starts with vani… |
| hook:is_fire_source | server | replace | block:state | On an authoritative server, whether the block `state` at `pos`, under a fire, keeps that fire burning (`FireBlock.tick`'s check of the dimension's `infiniburn` tag), asked on every tick of t… |
| hook:is_ladder | both | listen | block:state | Whether a living entity climbs the block state this part is attached to (`IBlockExtension.isLadder`, which `LivingEntity.onClimbable` asks of the block the entity stands in). `entity` is the… |
| hook:is_not_replaceable_by_pick_action | server | listen | item:stack | NeoForge's `IItemExtension.isNotReplaceableByPickAction`: must a pick (the pick-block key) leave `stack`, in hotbar `slot` (0 to 8), where it is? `player` is the player picking. `not_replace… |
| hook:is_pathfindable | server | collect | block:state | Changes whether a path of a `PathComputationType` (`Land`, `Water` or `Air`) may go through a block state. `event.pathfindable` starts with the block's own answer. The answer depends on the … |
| hook:is_piglin_currency | both | listen | item:stack | NeoForge's `IItemExtension.isPiglinCurrency`: is `stack` barter currency to a piglin (`PiglinAi.isBarterCurrency`)? `currency` arrives with vanilla's answer, whether the stack is a `minecraf… |
| hook:is_primary_item_for | server | listen | item:stack | NeoForge's `IItemExtension.isPrimaryItemFor`: is `stack`'s item primary for `enchantment` (an id such as `minecraft:sharpness`), so that enchantment selection may offer it? Selection (`Encha… |
| hook:is_signal_source | server | listen | block:state | `BlockState.isSignalSource`: set `source` for a block of yours that gives a signal, so redstone wire beside it connects to it. Authoritative servers only. |
| hook:is_slime_block | server | collect | block:state | Whether the block state this part is attached to counts as a slime block to a piston (`IBlockExtension.isSlimeBlock`, which `PistonStructureResolver` asks wherever it tells slime from honey)… |
| hook:is_sticky_block | server | collect | block:state | Whether the block state this part is attached to is sticky to a piston (`IBlockExtension.isStickyBlock`): set `sticky` to decide. `sticky` starts with vanilla's answer, true for `minecraft:s… |
| hook:is_valid_bonemeal_target | both | replace | block:state | A block nothing in Horizon knows a `BonemealableBlock` for is about to take bone meal: vanilla's `BonemealableBlock.isValidBonemealTarget`, `state` the block's own state at `pos`. Answer `va… |

## Меню — 10

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:menu_background | client | listen | — | The normal menu blur request, before finite/range validation. None disables it. |
| hook:menu_button | server | listen | block_entity:entity | A player pressed a mod container's button (`clickMenuButton`), on the server. The block entity is out of the world during the call; mods may change it and the clicking player's carried stack… |
| hook:menu_clicked | server | listen | — | A click in a menu a mod opened (`native_open_menu`), which moved nothing: the menu's `slot` (its own first, then the player's inventory, `native_menu_inventory_slot`; -999 outside), the `but… |
| hook:menu_closed | server | listen | — | A menu a mod opened closed: the player closed it, the server or a mod opened another, or the player left. |
| hook:menu_extra_data | server | replace | — | Block `block` at `pos` opens its mod menu type `menu` for server player `player`: set `data` to hand the menu's screen bytes of your own (a machine's tier, mode or recipes), up to 32 KiB, wh… |
| hook:menu_links | server | collect | — | Containers exposed by linked slots of server player `player`'s open mod menu `menu` (`namespace:path`) at `pos`. The player's state is not swapped in. Push container positions to `links`, in… |
| hook:menu_quick_move | server | cancel | block_entity:entity | A player shift-clicked slot `slot` of the menu of the mod block entity at `pos` (`AbstractContainerMenu.quickMoveStack`, the method a Java menu overrides), on the server, before the game's o… |
| hook:menu_slot_rules | both | listen | menu:menu | Slot placement and stack limits for registered vanilla and mod menus; mounts use `horizon:mount_inventory`, while player inventory and the creative picker have no registered type. `slot` is … |
| hook:menu_still_valid | server | listen | menu:menu | Whether a player's block menu of a mod menu type stays open (`AbstractContainerMenu.stillValid`). Asked on the server each tick a player has the menu of the block at `pos` open, and before e… |
| hook:menu_transfer | server | replace | menu:menu | A recipe viewer's "+" on a mod menu (JEI's `IRecipeTransferHandler`): move one set of `recipe`'s ingredients (as many as the items allow with `max`) from `player`'s inventory into the open m… |

## Мобы — 10

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:mob_despawn | server | listen | — | NeoForge's `MobDespawnEvent`: the mob `mob` (of type `kind`, at `pos`) is about to run `Mob.checkDespawn`, which fires once per tick for every mob that is ticked or only checked for despawni… |
| hook:mob_effect_added | server | listen | — | NeoForge's `MobEffectEvent.Added`, vanilla's `MobEffect.onEffectStarted`: every `LivingEntity.addEffect` of the content mod's effect `effect`, new or not, changed or not, after `on_effect_ad… |
| hook:mob_effect_applicable | server | replace | — | NeoForge's `MobEffectEvent.Applicable`, vanilla's `LivingEntity.canBeAffected`: asked wherever the game checks whether the resolved `EffectKey` `effect` (`minecraft:poison`) can land on the … |
| hook:mob_effect_expired | server | cancel | — | NeoForge's `MobEffectEvent.Expired`, vanilla `LivingEntity.tickEffects`: the resolved `EffectKey` `effect` (`minecraft:speed`, amplifier `amplifier`) on the living entity `entity` (a [`Livin… |
| hook:mob_effect_remove | server | cancel | — | NeoForge's `MobEffectEvent.Remove`, vanilla `LivingEntity.removeEffect`: the resolved `EffectKey` `effect` (`minecraft:speed`, amplifier `amplifier`) on the living entity `entity` (a [`Livin… |
| hook:mob_killed | server | listen | — | `player`'s melee blow killed the mob `entity` of `kind` (other deaths aren't told yet). It only hears, after the blow landed. Server-side. |
| hook:mob_spawn_placement_check | server | listen | — | NeoForge's `MobSpawnEvent.SpawnPlacementCheck`: may the entity type `kind` spawn at `pos` in `level` for `reason`? It is asked after vanilla's own spawn predicate (`SpawnPlacements.checkSpaw… |
| hook:mob_spawn_position_check | server | listen | — | NeoForge's `MobSpawnEvent.PositionCheck`: may the freshly created mob of type `kind` stand at `pos` (its position, a mob's centre) in `level` for `reason`? Vanilla's two checks are `Mob.chec… |
| hook:mob_spawned | server | listen | — | A new mob of `kind` joined `dimension` at `pos`: `natural` when the world's spawning made it, false when something else did (a breed, a raid, a spawner, a conversion, `/summon`, and the seco… |
| hook:mob_split | server | cancel | — | A slime, magma cube or sulfur cube is dying and about to split into smaller ones (NeoForge's `MobSplitEvent`, vanilla's `AbstractCubeMob.remove`): `parent` is its entity id, `kind` its type,… |

## Сервер — 9

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:server_about_to_start | server | listen | — | The server is about to open its worlds: nothing of the world is loaded yet (NeoForge's `ServerAboutToStartEvent`, "called before the server begins loading anything"). Vanilla's `MinecraftSer… |
| hook:server_chat | server | cancel | — | NeoForge's `ServerChatEvent`: a player's chat message, through their chain and the chat filter, is about to be broadcast. `player_id` is the server's entity id for the player, `player` their… |
| hook:server_list_ping | server | cancel | — | Paper's `PaperServerListPingEvent`: a client asked a server for its status (the server list's ping, the status request in the status protocol state), and the answer is about to be sent. `pro… |
| hook:server_started | server | listen | — | The server has opened its worlds and is about to run its tick loop (NeoForge's `ServerStartedEvent`): every level is loaded, no player has joined, and the first tick has not run. Fired where… |
| hook:server_starting | server | listen | — | Fired once immediately after `server_about_to_start`, before the server accepts play, on both integrated and dedicated servers. A failed startup still reaches `server_stopped`. |
| hook:server_stopped | server | listen | — | Fired once at the end of server teardown, after `server_stopping` and the final save attempt and storage release. Also fired when startup or teardown fails after startup began, including whe… |
| hook:server_stopping | server | listen | — | The server begins teardown (NeoForge's `ServerStoppingEvent`), including after startup or the tick loop failed: the start of vanilla's `MinecraftServer.stopServer`, with the worlds still loa… |
| hook:server_tick | server | listen | — | The authoritative server tick's phases: `ServerTickStart` before any level is ticked (NeoForge's `ServerTickEvent.Pre`), `ServerTickEnd` after the last (`.Post`). Read blocks with `native_se… |
| hook:server_tick_rate_changed | server | listen | — | `/tick rate` set the server's rate, or a `/tick sprint` ended (`MinecraftServer.onTickRateChanged`, before its autosave wait is adjusted). Vanilla calls this for every `/tick rate`, the rate… |

## Мир — 8

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:world_border_bounds_change_finish | server | listen | — | A timed world-border size change finished on the server, after its final size was applied. Server-side, including the single-player server. |
| hook:world_border_bounds_changed | server | listen | — | The server world's border bounds changed, either immediately or when its timed size change was requested. |
| hook:world_border_center_changed | server | listen | — | The server world's border center changed. |
| hook:world_drawn | client | listen | — | The world is drawn (see [`WorldDrawn`]). Not called on the title screen's panorama. |
| hook:world_lifecycle | server | listen | — | The world's phases, read-only; `error_text` carries the engine's own open-failure text, empty otherwise. Server-side. A server loop or final save failure fires `WorldCloseFailed` with the er… |
| hook:world_saved | server | listen | — | The server completed a world save cycle. `wait` says chunk writes were flushed before returning. |
| hook:world_view_drawn | client | listen | — | A world view is drawn (see [`WorldViewDrawn`]): once per view taken this frame, after the frame's world and before [`world_drawn`], the views seen in a view (its `parent`, one `nesting_depth… |
| hook:world_views | client | collect | — | Asked once as each frame is built (not on the title screen's panorama): push the world views (see [`WorldView`]) your mod wants drawn this frame, each parent before the views seen in it. The… |

## Проверки should_* — 7

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:should_apply_effect_tick_this_tick | server | listen | — | `MobEffect.shouldApplyEffectTickThisTick` for a content mod's effect `effect` (an `EffectKey` for `ruby:bleeding`), each tick a player or a mob has it, in `MobEffectInstance.tickServer` befo… |
| hook:should_cause_block_break_reset | client | listen | item:stack | NeoForge's `IItemExtension.shouldCauseBlockBreakReset`: does a break restart because the main hand changed? `stack` is the stack the break began with (vanilla's `destroyingItem`), `held` the… |
| hook:should_cause_reequip_animation | client | listen | item:stack | NeoForge's `IItemExtension.shouldCauseReequipAnimation`: does the first-person hand lower and raise again to show `stack`, the stack the hand holds now? `old` is the stack the hand shows (`N… |
| hook:should_check_weak_power | server | collect | block:state | `IBlockExtension.shouldCheckWeakPower`: set `check` to decide whether indirect power is read through this block. `check` starts with vanilla's conductor answer. `direction` is the input side… |
| hook:should_display_fluid_overlay | client | collect | block:state | Whether a fluid's side beside a block state uses the fluid's overlay sprite (water's `water_overlay`) instead of its flowing sprite (`IBlockExtension.shouldDisplayFluidOverlay`): set `event.… |
| hook:should_hide_adjacent_fluid_face | client | collect | block:state | Whether a block state hides the face a fluid beside it draws toward it (`IBlockExtension.shouldHideAdjacentFluidFace`): set `event.hidden` and the fluid's face toward the block is not drawn.… |
| hook:should_redstone_wire_connect_to | server | collect | block:state | `BlockBehaviour.shouldRedstoneWireConnectTo`: set `connected` to say whether redstone wire connects to the block `state` at `pos`. `direction` points from the wire toward the neighbouring bl… |

## Использование — 7

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:use_animation | client | listen | item:stack | `Item.getUseAnimation` of `stack` in use, for first- and third-person rendering. `animation` arrives with the item's vanilla answer; mods may change it. A `Spear` override on an item without… |
| hook:use_duration | both | listen | item:stack | `Item.getUseDuration` of `stack`, in ticks: `duration` arrives with vanilla's (a consumable's time, 72000 for a shield, a spear, a bow, 0 for an item with no use over time). A mod's own item… |
| hook:use_item | both | replace | item:stack | A player uses `stack` (right click) with `self.hand`: in the air, or on a block once `native_use_on` let it through, where `Item.use` starts. Runs on both logical sides after the global righ… |
| hook:use_item_on | server | replace | block:state | `BlockBehaviour.useItemOn`: the block's own behaviour, with the held item, on the server for each player. An answer replaces the template's behaviour; `TryWithEmptyHand` tries `useWithoutIte… |
| hook:use_item_on_block | both | cancel | — | `UseItemOnBlockEvent`: after a phase was chosen, before its Part or vanilla behaviour. Cancel skips that behaviour and returns `cancellation_result` (initially `TryWithEmptyHand`). In `ItemB… |
| hook:use_on | both | replace | item:stack | A player uses `stack` (right click) with `self.hand` on the block at `pos`, `face` the face clicked (`[0, 1, 0]` is the top), once the block itself let the click through (a chest still opens… |
| hook:use_without_item | server | replace | block:state | `BlockBehaviour.useWithoutItem`: the captured state's empty-hand method, after useItemOn asks for it, on the server and main hand only. |

## Жидкости — 6

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:fluid_flow | both | listen | — | The current of the fluid block at `pos` (`FlowingFluid.getFlow`, the vector that pushes an entity standing in it) is about to push a player, mob, item, experience orb, armor stand or arrow. … |
| hook:fluid_level_change | server | cancel | — | A flowing fluid at `pos` is about to change level. `fluid` is `water` or `lava`; the levels are 0 through 8. Set `cancel` to keep the old level. Server-side. |
| hook:fluid_place_block | server | cancel | — | Liquid at `liquid_pos` is about to place `state` at `pos`. Set `cancel` to prevent placement or change `new_state` to replace it. Server-side. |
| hook:fluid_rules | server | listen | fluid:fluid | How a mod's world fluid flows at `pos`, starting from what it declared (NeoForge's `BaseFlowingFluid` and `FluidType` getters: `getTickDelay`, `getDropOff`, `getSlopeFindDistance`, `canConve… |
| hook:fluid_tick | server | cancel | — | The fluid at `pos` is about to run its scheduled tick (`FlowingFluid.tick`). `fluid` is `water`, `lava` or a mod fluid's id. Set `cancel` and the tick does nothing at all: no level change, n… |
| hook:fluid_tooltip | client | listen | — | `FluidTooltipEvent`: the tooltip of `stack`, a fluid the game draws a slot of (the recipe viewer's fluid wells), once its name, its amount in millibuckets and, with F3+H, its id are in `line… |

## Камера — 6

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:camera_distance | client | listen | — | Final scaled third-person camera distance, before visual-shape collision clipping. `entity` includes its living scale/distance and optional mount scale/distance. Only finite requests in 0..=… |
| hook:camera_pose | client | listen | — | The camera this frame is drawn from, `partial` ticks past the last tick, after vanilla placed it (`Camera.update`): its position, and its yaw and pitch in degrees. Set them to draw the world… |
| hook:camera_roll | client | listen | — | The roll of the camera this frame is drawn from, in degrees about its view direction, asked right after `camera_pose` with the same `partial`. It starts at 0 each frame and is kept within a … |
| hook:camera_shake | client | listen | — | The camera shake native mods ask for in this frame, `partial` ticks past the last tick (0 to 1): add your pitch, yaw and roll in degrees and your offset in blocks, along the camera's right, … |
| hook:camera_submersion | client | listen | — | Camera submersion fog type (`Camera.getFluidInCamera`), checked before fog and camera fluid effects are set up. Allows native mods (such as Freecam) to clear underwater, lava or powder snow … |
| hook:camera_type_cycle | client | listen | — | `key.togglePerspective` (F5) is cycling the window's camera type (`Minecraft.handleKeybinds` calling `Options.setCameraType(getCameraType().cycle())`): `previous` is the type it leaves, and … |

## Чанки — 6

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:chunk_load | server | listen | — | Chunk `chunk` (`[x, z]`, in chunks) of `dimension` came into the world (NeoForge's `ChunkEvent.Load`): `new` when it was just generated, false when read from the save. A flat world's chunk t… |
| hook:chunk_sent | server | listen | — | `chunk`'s packet went to `player` (NeoForge's `ChunkWatchEvent.Sent`, at the end of `PlayerChunkSender.sendChunk`), after `chunk_watch`, so a mod can send its own data for the chunk now. Tol… |
| hook:chunk_ticket_level_updated | server | listen | — | `chunk`'s ticket level went from `old` to `new` (NeoForge's `ChunkTicketLevelUpdatedEvent`, from `ChunkMap.updateChunkScheduling`): a player, a forced chunk, a portal or the dragon fight's a… |
| hook:chunk_unload | server | listen | — | Chunk `chunk` of `dimension` left the world (NeoForge's `ChunkEvent.Unload`), with a level that closes for being empty too. Don't read its blocks. Its block entities are still there, but cha… |
| hook:chunk_unwatch | server | listen | — | `player` stopped watching `chunk` (NeoForge's `ChunkWatchEvent.UnWatch`, `ChunkMap.dropChunk`): it left their view, or they leave the level (through a portal or a teleport, or respawning) or… |
| hook:chunk_watch | server | listen | — | `player` started watching `chunk` (NeoForge's `ChunkWatchEvent.Watch`): the chunk came into their view and goes to their client, once until `chunk_unwatch`. Vanilla tells it as the chunk is … |

## Звук/проигрывание — 6

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:play_hit_sound | client | cancel | block:state | Asked before a mining hit sound, including the initial hit, every fourth breaking tick, and the level-event route. Return Flow::Cancel when the part handled the sound through ClientHost and … |
| hook:play_level_sound_at_entity | both | cancel | — | A sound bound to `entity` is about to play (NeoForge's `PlayLevelSoundEvent.AtEntity`, in `Level.playSeededSound`'s entity overload, `playSound(except, sourceEntity, ...)`): a goat horn, a f… |
| hook:play_level_sound_at_position | both | cancel | — | A sound is about to play at `position` in `level` (NeoForge's `PlayLevelSoundEvent.AtPosition`, in `Level.playSeededSound`): every server sound not bound to an entity, mobs' own sounds inclu… |
| hook:play_sound | client | listen | — | `starting` is true for starts and loop replays, false for a live channel refresh. A live refresh applies only volume and pitch transiently; `None` stops the channel. Invalid edited numeric v… |
| hook:play_sound_source | client | listen | — | A sound that is not streamed has started on `channel` (`PlaySoundSourceEvent`), after the engine set its pitch, volume, attenuation, looping and position: `sound` is what is playing, after `… |
| hook:play_streaming_source | client | listen | — | A streamed sound (music, a record) has started on `channel` (`PlayStreamingSourceEvent`): `sound` is what is playing, after `play_sound`'s edits. A notice: the channel is an id only and give… |

## Получение — 5

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:get_arm_pose | client | replace | — | NeoForge's `IClientItemExtensions.getArmPose`: the pose of the arm that holds `stack` in `hand`, as a humanoid model draws it (local and remote players and humanoid mobs). `humanoid` borrows… |
| hook:get_enchantment_level | both | listen | — | `GetEnchantmentLevelEvent`: the enchantments gameplay sees on `stack`, starting from its own `minecraft:enchantments`. `target` is the one enchantment a read asks for (`ItemStack.getEnchantm… |
| hook:get_enchantment_level_for | both | listen | — | `GetEnchantmentLevelForEvent`: the same enchantment-level read as `get_enchantment_level`, but only asked when the caller knows who wears or holds the stack. `owner` is that entity and `mod_… |
| hook:get_equip_sound | server | listen | item:stack | NeoForge's `IItemExtension.getEquipSound`: the sound event `stack` plays when it is equipped in equipment slot `slot` (`head`, `chest`, `legs`, `feet`, `offhand`, `mainhand`, or a mod's own … |
| hook:get_equipment_drop_chance | server | listen | — | A dying mob `entity` of `kind` is about to roll its drop chance for the item `stack` in `slot` (`Mob.dropCustomDeathLoot`, NeoForge's `GetEquipmentDropChanceEvent`). `original_chance` is `Dr… |

## Взрывы — 5

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:explosion_detonate | server | collect | — | An explosion at `center` in `dimension` (`minecraft:overworld`) is about to break `blocks` and reach `entities`: `ServerExplosion.explode` with its `toBlow`, before any block or entity is hi… |
| hook:explosion_knockback | server | collect | — | An explosion at `center` in `dimension`, about to break `blocks`, pushes `entity` (None for a player, whom `host.players().acting_player()` names): `ServerExplosion.hurtEntities`, after the … |
| hook:explosion_prime | server | listen | — | A server explosion is about to begin at `center`, with `radius` (Bukkit's `ExplosionPrimeEvent`). This is listen-only: the explosion proceeds as usual. Server-side, including the single-play… |
| hook:explosion_resistance | server | replace | block:state | On an authoritative server, the explosion resistance of the block `state` at `pos` against `explosion` (`IBlockExtension.getExplosionResistance`), asked as a ray of the blast enters the bloc… |
| hook:explosion_start | server | cancel | — | A server explosion is about to happen (`ExplosionEvent.Start`, in `ServerLevel.explode` before `ServerExplosion.explode`): every one, TNT, creepers, beds and anchors, fireballs, withers, end… |

## Уровень — 5

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:level_load | server | listen | — | `dimension`'s level opened on the server (NeoForge's `LevelEvent.Load`, posted in `MinecraftServer.createLevels`): before any of its chunks (`chunk_load`), so a mod sets up what it keeps for… |
| hook:level_save | server | listen | — | `dimension`'s level was saved (NeoForge's `LevelEvent.Save`, in `ServerLevel.save`): its level data, chunks and entities, by the autosave, `/save-all`, a pause, a closing level or the server… |
| hook:level_tick_post | both | listen | — | After a successful level tick pass on either logical side; never after a failed tick. `host.server_has_time()` says whether optional work still fits in the tick (`LevelTickEvent.hasTime`); a… |
| hook:level_tick_pre | both | listen | — | Before a level's tick pass on either logical side. `level` identifies the level. `host.server_has_time()` says whether optional work still fits in the tick (`LevelTickEvent.hasTime`); always… |
| hook:level_unload | server | listen | — | `dimension`'s level closed (NeoForge's `LevelEvent.Unload`, posted after `level.close()` in `MinecraftServer.stopServer`), after its last save: drop what the mod kept for it. A level other t… |

## Добавление — 5

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:add_attribute_tooltips | client | listen | — | `AddAttributeTooltipsEvent`: the lines that follow a stack's attribute lines (`ItemStack.addAttributeTooltips`), after the modifiers the stack shows and `gather_skipped_attribute_tooltips` l… |
| hook:add_client_reload_listeners | client | listen | — | Register client asset reload listeners before a reload stages its assets (NeoForge's `AddClientReloadListenersEvent`, the client's counterpart of `add_server_reload_listeners`): the first lo… |
| hook:add_pack_finders | both | listen | — | Add discoverable resource or data packs before a repository selects its packs (`AddPackFindersEvent`). The builder reports the repository's pack type. Runs at startup and whenever that repos… |
| hook:add_section_geometry | client | listen | — | Extra geometry in chunk section meshes (NeoForge's `AddSectionGeometryEvent`): `register(renderer)` adds the mod's own `SectionGeometry`, which the mesher asks to add its quads every time it… |
| hook:add_server_reload_listeners | server | listen | — | Register server data reload listeners after packs are selected. The host gives registry access at registration, as `AddServerReloadListenersEvent.getRegistryAccess` does. Runs every data loa… |

## Prepare — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:prepare_hopper_transfer | server | listen | — | A hopper at `pos` began an item transfer attempt. This runs after its cooldown and enabled checks, before pushing or pulling any items. Server-side, including the single-player server. |
| hook:prepare_item_craft | server | replace | — | A crafting-grid result was prepared for a server player; `pos` is the crafting table, or None for the inventory grid. Change `result` before it is sent. |
| hook:prepare_item_enchant | server | listen | — | Enchanting offers were calculated for a server player at `pos`. Change `costs` before they are sent to the menu. |
| hook:prepare_smithing | server | replace | — | A smithing result was prepared for a server player at `pos`. Change it before it is sent. |

## Лут — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:loot_condition | server | collect | — | A loot condition of a mod's own kind: the entry named a `type` in a namespace outside `minecraft:`. The kind, the JSON, the context and whether it holds are here (`holds` starts `false`; a m… |
| hook:loot_drops | server | collect | — | A block broke or a mob died, and `drops` are the items about to drop, in the order they drop: what the loot tables rolled (after `loot_table_load`'s changes), and for a mob what it wore, hel… |
| hook:loot_function | server | collect | — | A loot function of a mod's own kind: the entry named a `type` in a namespace outside `minecraft:`, and the roll kept it for this call. The kind and JSON file input accompany owned API contex… |
| hook:loot_table_load | server | collect | — | A native mod's hook point (docs/modding/src/how-to/native-mods.md), declared in `hooks/*.rs` with the game's: the loot table `id` (`minecraft:chests/simple_dungeon`, `minecraft:blocks/stone`… |

## Поршни — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:piston_carries_block_entity | both | replace | block:state | Whether a piston carries your block `state` at `pos` with its block entity: asked at the last step of `PistonBaseBlock.isPushable`, after the block's push reaction, for a block that is other… |
| hook:piston_post | server | listen | — | On an authoritative server, the piston at `piston` pushed the blocks at `push` one step `direction` (`[0, 1, 0]` is up; pulling when it retracts, `extending` false) and destroyed those at `d… |
| hook:piston_pre | server | cancel | — | On an authoritative server, the piston at `piston` is about to push the blocks at `push` one step `direction` (`[0, 1, 0]` is up; pulling when it retracts, `extending` false) and destroy tho… |
| hook:piston_push_reaction | both | replace | block:state | Resolve a state's piston reaction at load and reload on both sides. None keeps the properties' reaction. Answers must depend only on state. Unbreakable blocks still refuse movement. The reac… |

## Наковальня — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:anvil_craft_post | server | listen | — | A player took an anvil's result at `pos` and the levels, inputs and anvil wear are done (`AnvilCraftEvent.Post`); a broken anvil is already air. `craft` holds the inputs and the result as th… |
| hook:anvil_craft_pre | server | cancel | — | A player took an anvil's result at `pos` (`AnvilCraftEvent.Pre`), before the levels are charged, the inputs used up and the anvil worn. `craft` holds the inputs and the result as they were b… |
| hook:anvil_damaged | server | listen | — | An anvil at `pos` took damage, changing its block from `from` to `to`. `to` is air when the anvil broke. Server-side. |
| hook:anvil_update | both | cancel | — | An anvil at `pos` made vanilla's result with a left input, for `player` (UUID) and `player_entity_id` (`AnvilUpdateEvent`, after `AnvilMenu.createResult`), whenever an input or the name chan… |

## Рельсы — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:rail_can_make_slopes | server | collect | block:state | Whether the rail `state` at `pos` may climb toward a raised rail beside it (`IBaseRailBlockExtension.canMakeSlopes`). `can` starts true, as for every vanilla rail; set false to keep it flat … |
| hook:rail_direction | both | collect | block:state | The track the rail `state` at `pos` lays for `cart` (`IBaseRailBlockExtension.getRailDirection`), so a switch track or a one-way rail can turn a cart differently from its stored shape. `shap… |
| hook:rail_flexible | server | collect | block:state | Whether the rail `state` at `pos` may make corners (`IBaseRailBlockExtension.isFlexibleRail`). `flexible` starts true for a plain rail and false for the straight ones (powered, detector, act… |
| hook:rail_valid_shape | server | collect | block:state | Whether the rail `state` may take `shape` (`IBaseRailBlockExtension.isValidRailShape`), asked as it connects to its neighbours (`RailState`) before the shape is written. `valid` starts true … |

## Replay — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:replay_advanced | client | listen | — | A once-a-frame sample of the replay's clock, on a frame it moved: `position_ms` is where it is now, in ms from the recording's start (0 to its length), after the recording's packets up to th… |
| hook:replay_closed | client | listen | — | The replay of `recording` closed, whatever closed it: a mod's `replay_close`, Escape, the pause menu's Disconnect, or another replay opening over it. Heard once, after the replay is gone (`h… |
| hook:replay_open_failed | client | listen | — | A `replay_open` the game accepted opened nothing: `request` is the id the call returned, `recording` the id it was asked for, `error` why: - `Superseded`: a later `replay_open` replaced it b… |
| hook:replay_opened | client | listen | — | A replay is open and its first frame is set up: `recording` is its id (as `replay_open` takes it; empty for a recording no id names), `duration_ms` its length, `standalone` whether it owns i… |

## Мод — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:mod_container_viewers | server | listen | — | The number of players with the mod container at `pos` of `dimension` open went from `previous` to `viewers` (vanilla's `ContainerOpenersCounter`, as a barrel keeps it): 0 to more than 0 is `… |
| hook:mod_mismatch | both | collect | — | A saved mod list (code and content mods) was read while opening a world. Fires even when the list is empty or unchanged, never when absent, once per open. Versions use the loader's compariso… |
| hook:mod_slot_changed | server | listen | — | A mod's own equipment slot has changed: the committed notice, after the mod wrote its stack. The fields are `mod_slot_will_change`'s without `cancel`: `holder`, `slot`, `index`, `cosmetic`, … |
| hook:mod_slot_will_change | server | cancel | — | A mod's own equipment slot is about to change: the cancellable moment, before the mod writes its stack. `holder` is the entity, `slot` the bare slot id (`ring`), `index` the slot's index and… |

## Печь — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:furnace_burn | server | listen | — | A furnace at `pos` consumed fuel and began or resumed burning it. `fuel` is the item consumed from its fuel slot. Server-side. |
| hook:furnace_extract | server | listen | — | A server player took an output from a furnace at `pos`; `item` is the output item id and `count` is how many were taken. The player's state is not swapped in. |
| hook:furnace_smelt | server | listen | — | A furnace finished smelting `item` into `result` at `pos`. Server-side. |
| hook:furnace_start_smelt | server | listen | — | A furnace at `pos` began cooking `item` (its cooking timer advanced from zero). Server-side. |

## GUI — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:gui_layer_draw | client | listen | — | Draw one HUD layer a mod registered (`register_gui_layers`), each frame the HUD shows, between that layer's `gui_layer_pre` and `gui_layer_post`; not asked when a mod's `gui_layer_pre` hid i… |
| hook:gui_layer_post | client | listen | — | After one of vanilla's HUD layers (or after the layer a mod hid), with the ids of `gui_layer_pre`: draw here to put something above the layer (`RenderGuiLayerEvent.Post`). |
| hook:gui_layer_pre | client | cancel | — | Before one of vanilla's HUD layers is drawn (`RenderGuiLayerEvent.Pre`): draw here to put something below the layer, or set `canceled` to hide it. `layer` is the layer's id, in the order Hor… |
| hook:gui_render_post | client | listen | — | After the complete normal GUI batch, including screens, prompts, toasts, debug overlays, the pad cursor and IME. Fires even with F1 or a menu open; file/world loading and resource-reload ove… |

## Транспорт — 4

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:vehicle_create | server | listen | — | A boat or minecart was created at `pos`, after it joined the level. `kind` is the vehicle type. Server-side. |
| hook:vehicle_damage | server | cancel | — | A vehicle is about to take damage from a player's attack. `kind` is `boat` or the minecart type; mods may change `damage` or set `cancel` to leave its damage and wobble unchanged. The attack… |
| hook:vehicle_destroy | server | listen | — | A boat or minecart is about to be destroyed at `pos`. TNT minecarts that prime instead of breaking are not heard. Server-side. |
| hook:vehicle_moved | server | listen | — | A boat or minecart (`kind`, `minecraft:oak_boat`) moved since the last tick (`VehicleMoveEvent`): `from` and `to` are its positions, heard after the tick moved it. Once a tick for each vehic… |

## Данные — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:data_map_types | server | collect | — | The server is assembling its data tables, as for `data_pack_files` (a world's first open and every `/reload`): push the data map types your mod registers (NeoForge's `RegisterDataMapTypesEve… |
| hook:data_maps_updated | both | listen | — | The data maps of a registry were reloaded on the server or synced to the client (NeoForge's `DataMapsUpdatedEvent`): the place to build caches from the new values or post-process them. `regi… |
| hook:data_pack_files | server | collect | — | The server is assembling its data tables from the world's data packs (`ReloadableServerResources`): a world is opening, or `/reload` was run, and the recipes, tags, loot and advancements are… |

## Подсказки — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tooltip | client | collect | item:stack | `Item.appendHoverText`: an item's own lines in its tooltip, after its name and before its components' (enchantments, lore, attributes). Add lines to `lines`, which arrives empty, each with a… |
| hook:tooltip_component | client | replace | item:stack | Client-side image component for this stack's tooltip. Answer its width/height in GUI pixels; finite positive dimensions reserve space after text and any vanilla bundle component. None keeps … |
| hook:tooltip_component_draw | client | listen | item:stack | Render the measured component at origin, inside the tooltip background. Stack is the component's data. Use native_sprite/native_fill/native_text; Size is the whole tooltip content box: the w… |

## Эндер — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:ender_chest_opened | server | listen | — | A guest opened an ender chest: the menu shows the guest's own inventory. Heard after `container_opened` let the menu open, so a cancelled open is not heard. `player` is the guest's UUID and … |
| hook:ender_entity_teleport | server | cancel | — | An enderman or a shulker is about to teleport on its own (`EntityTeleportEvent.EnderEntity`). A mod may move `target` or cancel. It is given the loop `context` of the side that ticks the ent… |
| hook:ender_pearl_teleport | server | cancel | — | A server player's or mob's ender pearl is about to teleport its `owner` (`EntityTeleportEvent.EnderPearl`, `ThrownEnderpearl.onHit`). `owner` is the live entity handle, `pearl` its projectil… |

## config — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:config_loading | both | listen | — | A registered config was read (`ModConfigEvent.Loading`): `config` says whose, which file and its text, which the mod parses (TOML by convention). Every mod hears every config, so check `mod_… |
| hook:config_reloading | both | listen | — | A loaded config's file changed on disk (`ModConfigEvent.Reloading`): its new text. The game looks at the files' modification times once a second, on the window and on the server's tick; a fi… |
| hook:config_unloading | server | listen | — | A `Server` config is dropped as its server stops (`ModConfigEvent.Unloading`), after `server_stopping`; the next world reads it again. `Client` and `Common` configs stay until the game quits… |

## Инвентарь — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:inventory_block_start | server | cancel | — | A server player is about to open an inventory supplied by a block at `pos`. Set `cancel` to leave the inventory closed. The player's state is not swapped in. |
| hook:inventory_move_item | server | cancel | — | A hopper is about to move one item between containers, a composter's bone meal included. Set `cancel` to leave it in its source slot. A chest boat or minecart is reported at the block it is … |
| hook:inventory_tick | server | listen | item:stack | A server tick of `stack`, the stack a player carries in `slot`: where `Inventory.tick` calls `Item.inventoryTick`, for every stack, each tick, `/tick freeze` included (it stops the world, no… |

## Мышь — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:mouse_button_post | client | listen | — | An accepted raw button event finished dispatch, including a screen handler's early return. |
| hook:mouse_button_pre | client | cancel | — | Raw mouse button input on any screen, before dispatch; cancel skips dispatch and Post. Button/modifiers use the same GLFW encoding as screen hooks. Synthetic clicks skip it. |
| hook:mouse_scrolling | client | cancel | — | Gameplay scrolling after accumulation, before hotbar/spectator handling. `scroll` is scaled x/y, `accumulated` whole x/y steps, `buttons` left/middle/right, and `cursor` the GUI position. Ca… |

## Создание — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:create_fluid_source | server | listen | — | A fluid source at `pos` (`state`) is about to count towards turning the flowing fluid beside it into a source (NeoForge's `CreateFluidSourceEvent`, `FlowingFluid.getNewLiquid`): two counted … |
| hook:create_skull_models | client | collect | — | Skull models for a mod's own skull types (NeoForge's `EntityRenderersEvent.CreateSkullModels`): push a `SkullModel` per type, its `kind`, the model layer it is baked from and its default tex… |
| hook:create_spawn_position | server | cancel | — | Before a new server level selects its initial world spawn (NeoForge's `LevelEvent.CreateSpawnPosition`). |

## right — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:right_click_block | both | cancel | — | A player right clicks a block (NeoForge's `PlayerInteractEvent.RightClickBlock`): once per hand, where `useItemOn` starts, on the clicking client and on the server (`click` says which, with … |
| hook:right_click_empty | client | listen | — | The local player right-clicks empty space with an empty `hand`. Client-side only; the server does not receive this event. |
| hook:right_click_item | both | cancel | — | `PlayerInteractEvent.RightClickItem`, immediately before `Item.use`. Cancel skips its Part and vanilla behaviour; its result defaults to `Pass`. `Success`, `SuccessServer` and `Consume` end … |

## Зелья — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:potion_brew_post | server | listen | — | A brewing stand at `pos` brewed (`PotionBrewEvent.Post`, at the end of `BrewingStandBlockEntity.doBrew`), or `potion_brew_pre` was cancelled: `stacks` holds its five slots after the brew (or… |
| hook:potion_brew_pre | server | cancel | — | A brewing stand at `pos` is about to brew (`PotionBrewEvent.Pre`, in `BrewingStandBlockEntity.doBrew`): `stacks` is a copy of its five slots (three bottles, the ingredient, the fuel). Set `c… |
| hook:potion_splash | server | listen | — | A thrown splash or lingering potion applied its hit effects. |

## Рецепты — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:recipe_book_categories | both | listen | — | Supply categories and vanilla-shaped displays for custom recipe types. Asked lazily once per recipe table. Use the Host's recipe table to build `RecipeBookCategory::displays` from the type's… |
| hook:recipe_property_sets | both | collect | — | Items a mod's own recipe type takes in a station slot, added to the recipe property sets (`RecipeManager.RECIPE_PROPERTY_SETS`): what a furnace, blast furnace, smoker, campfire, smithing tab… |
| hook:recipe_sources | server | collect | — | Additional ingredient containers for server player `player` placing or checking a recipe in the mod crafting menu `menu` (`namespace:path`) at `pos`. The player's state is not swapped in. Pu… |

## compute — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:compute_fog_color | client | listen | — | Computed world fog RGB, after ordinary effects and before upload. Title panoramas skip it. Only finite RGB components in 0..=1 are accepted; alpha and distances stay unchanged. |
| hook:compute_fov | client | listen | — | World field of view, after normal calculation and zoom and before projection/Nausea. Called for world rendering and near-plane overlays; hand/HUD FOV uses its own path. Only finite values in… |
| hook:compute_fov_modifier | client | listen | — | Player FOV scale, once per client tick with a player, after vanilla effects and before zoom and easing. Invalid values or values outside 0.01..=10 revert to base. |

## brewing — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:brewing_complete | server | listen | — | A brewing stand finished brewing at `pos`, after its bottle contents were changed. Server-side. |
| hook:brewing_fuel | server | listen | — | A brewing stand at `pos` consumed `fuel` and gained brewing fuel. Server-side. |
| hook:brewing_start | server | listen | — | A brewing stand at `pos` began brewing `ingredient`, after fuel and the timer were set. Server-side. |

## Зачарования — 3

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:enchant_effect | server | listen | — | A `minecraft:post_attack` effect of a mod's own kind, on a mob a player's weapon hit: the entry says `enchanted` attacker and `affected` victim, its `requirements` passed, and its `effect` n… |
| hook:enchant_item | server | listen | — | A server player applied an enchantment at `pos`; `item` is the finished item and `levels` the levels charged. The player's state is not swapped in. |
| hook:enchant_power_bonus | both | collect | block:state | The enchanting power the block `state` at `pos` gives the enchanting table at `table_pos` (`IBlockExtension.getEnchantPowerBonus`), asked for each of the table's bookshelf offsets (`Enchanti… |

## customize — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:customize_boss_event_progress | client | cancel | — | One boss bar is about to be drawn (NeoForge's `CustomizeGuiOverlayEvent.BossEventProgress`, in `BossHealthOverlay`): `bar` is the bar, `x` and `y` come in as its top-left corner in GUI pixel… |
| hook:customize_chat_overlay | client | listen | — | The in-game chat is about to be drawn (NeoForge's `CustomizeGuiOverlayEvent.Chat`, in `Gui.renderChat`): `x` and `y` come in as the chat's bottom-left corner in GUI pixels (0 and the GUI hei… |

## apply — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:apply_effect_tick | server | listen | — | `MobEffect.applyEffectTick`: the content mod's resolved `EffectKey` `effect` acts on `entity` in `dimension` (`minecraft:overworld`). Clear `keep` and the effect ends now, before it counts d… |
| hook:apply_enchantments | server | listen | item:stack | NeoForge's `IItemExtension.applyEnchantments`: the enchanting table applies `enchantments`, the list it chose for the clicked row as (id, level), to `stack`, the item in its input slot (`Enc… |

## raid — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:raid_spawn_wave | server | listen | — | A raid wave has been spawned at `pos`; `wave` is its one-based wave number and `raiders` counts the raiders, not the mobs they ride. |
| hook:raid_state_change | server | listen | — | A server raid at `pos` changed to `state` (`triggered`, `victory`, `loss` or `stopped`). `raid` identifies its owning level, including a parked level. A terminal raid already removed from st… |

## ingredient — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:ingredient | both | collect | — | A recipe ingredient of a mod's own kind: the entry named a type in a namespace outside `minecraft:`, and the loader kept it for this call. The kind and the converted NBT compound the file wr… |
| hook:ingredient_test | both | listen | — | A mod's own ingredient kind, matching a concrete stack at craft time: the ingredient's `test` calls here with the kind, its NBT compound and the stack being matched, `accept` already true (a… |

## map — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:map_decoration_types | both | collect | — | The map decoration types a mod adds (NeoForge's `RegisterEvent` for `Registries.MAP_DECORATION_TYPE`): push a `MapDecorationType` per type. Asked once at start, on every side. |
| hook:map_decorations | client | collect | — | Icons a mod puts on map `map` each time it is drawn: held, in an item frame or on the cartography table's screen (a map's pixels are its own; nothing is saved in the map). Push `MapDecoratio… |

## creeper — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:creeper_ignite | server | listen | — | A player ignited a creeper with an item. |
| hook:creeper_power | server | listen | — | Lightning charged a creeper. |

## portal — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:portal_create | server | listen | — | A Nether portal was built for a dimension travel, or an End platform was made for an arrival. `pos` is the lower corner of the Nether portal rectangle or the End platform origin. The complet… |
| hook:portal_spawn | server | cancel | — | A fire placed at `pos` (`state`) found an empty obsidian frame, `shape`, and is about to fill it with a nether portal (`BlockEvent.PortalSpawnEvent`, in `BaseFireBlock.onPlace`), in the Over… |

## armor — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:armor_hurt | server | cancel | — | Armor is about to take durability damage from a hit (NeoForge's `ArmorHurtEvent`, vanilla's `LivingEntity.doHurtEquipment`): once per hit, for the pieces that would wear, and first for the h… |
| hook:armor_stand_manipulate | server | cancel | — | A player takes an item from an armor stand or puts one on it (`ArmorStand.interact`, after the stand's disabled-slot checks and `swapItem`'s take/put locks, before anything moves): `stand_id… |

## debug — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:debug_entry_lines | client | collect | — | The lines of one enabled F3 debug entry a mod registered (`register_debug_entries`), asked each frame the overlay draws it. `id` is the entry's id; push its lines to `lines`, legacy colour c… |
| hook:debug_renderer_draw | client | listen | — | Draw one active debug renderer (`register_debug_renderers`), asked for each view of a world, after `submit_custom_geometry`. `id` is the renderer's id and every mod is asked about every id, … |

## enchanted — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:enchanted_block_loot | server | listen | — | NeoForge's `EnchantedBlockLootEvent`: a block's loot table is reading the level of `enchantment` on `tool` to decide what `state` at `pos` drops, in `ApplyBonusCount.run` or `BonusLevelTable… |
| hook:enchanted_entity_loot | server | listen | — | An entity's loot table reads an enchantment's level (NeoForge's `EnchantedEntityLootEvent`): asked in the middle of the roll, each time an `enchanted_count_increase` function or a `random_ch… |

## hopper — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hopper_inventory_search | server | listen | — | A hopper selected a container while searching for items to push or pull. Exactly one of `container` and `entity` identifies the target. |
| hook:hopper_pickup_item | server | cancel | — | A hopper at `pos` is about to pick up `count` of `item`. Set `cancel` to leave the dropped stack in the world. Server-side. |

## dispense — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:dispense_item | server | replace | item:stack | `DispenserBlock.getDispenseMethod`: choose a behaviour for any item, including vanilla items, on the authoritative server (not droppers). The block the dispenser faces is asked first (`dispe… |
| hook:dispense_method | server | replace | block:state | `DispenserBlock.getDispenseMethod`, before the item's `dispense_item`: the block the dispenser faces chooses what the dispense does, for any item, including vanilla items, on the authoritati… |

## entities — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:entities_load | server | listen | — | Entities from `chunk` finished loading into the server world. `count` is the number of saved entity records read. |
| hook:entities_unload | server | listen | — | Entities in `chunk` left the active server world and were queued for saving. `count` is the number of entity records. |

## trade — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:trade_select | server | listen | — | A server player selected trade `index` from `villager` in the trading menu. |
| hook:trade_with_villager | server | collect | — | A trade of a villager or a wandering trader was made (`MerchantResultSlot.onTake` once the offer is taken): `merchant` is the trader's entity id and `kind` its type (`minecraft:villager`, `m… |

## hanging — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hanging_break | server | cancel | — | An item frame (`minecraft:item_frame`, `minecraft:glow_item_frame`) or a painting (`minecraft:painting`), `kind` its entity type and `pos` the block it hangs in of the level `dimension` (a `… |
| hook:hanging_place | server | cancel | — | A server player places a hanging entity: an item frame (`minecraft:item_frame`, `minecraft:glow_item_frame`), a painting (`minecraft:painting`) or a leash knot (`minecraft:leash_knot`, when … |

## game — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:game_rule_changed | server | listen | — | A server game rule `rule` (`minecraft:keep_inventory`) was set to `value` (`GameRuleChangedEvent`, from `GameRules.set` with a server: `/gamerule`, the game rules screen, the management prot… |
| hook:game_shutting_down | both | listen | — | The game process is shutting down, after the client or dedicated server has stopped. Fires once on the process's game thread on an orderly exit, with the host for that side. NeoForge's `Game… |

## exp — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:exp_bottle | server | listen | — | An experience bottle broke and its experience was awarded. |
| hook:exp_drop | server | replace | block:state | Experience before enchantments (`IBlockExtension.getExpDrop`). First answer replaces vanilla sampling; the global break_block event may override it. Answers are clamped to 0..=32767. A panic… |

## left — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:left_click_block | server | cancel | — | A player left-clicks the block `state` at `pos`, `face` the face hit (`[0, 1, 0]` is the top): where `ServerPlayerGameMode.handleBlockBreakAction` takes a dig's start, after its reach, spawn… |
| hook:left_click_empty | client | listen | — | The local player left-clicks empty space, with any main-hand stack. Client-side only; the server does not receive this event. |

## gather — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:gather_effect_screen_tooltips | client | listen | — | `GatherEffectScreenTooltipsEvent`: the tooltip of the effect panel the cursor is over beside the survival or creative inventory. `tooltip` starts empty when the panel's information is fully … |
| hook:gather_skipped_attribute_tooltips | client | listen | — | `GatherSkippedAttributeTooltipsEvent`: the attribute modifiers a stack's tooltip leaves out (`ItemStack.addAttributeTooltips`), asked once before its attribute lines are built. Set `skip_all… |

## bounce — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:bounce_on | server | collect | block:state | An entity bounced off a block state this part is attached to (`Block.bounceOn`), after falling `event.fall_distance` blocks. It fires only when the entity bounced, just before vanilla sets i… |
| hook:bounce_restitution | both | collect | block:state | An entity landed on a block state this part is attached to and asks its restitution (`IBlockExtension.getBounceRestitution`, which `Entity.getBlockBounciness` asks of the block an entity lan… |

## sound — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sound_engine_load | client | listen | — | The sound engine opened its output (`SoundEngineLoadEvent`): once at window start, after each resource reload (with the `context` of the new resource generation) and when the output device c… |
| hook:sound_type | both | listen | block:state | The sound type of a block state this part is attached to (`IBlockExtension.getSoundType`) is being read, to play one of its sounds. `pos` is the block and `state` its state; `entity` is null… |

## music — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:music | client | listen | — | Choose this client's music, once a client tick: `music` and `volume` hold what vanilla chose (`Minecraft.getSituationalMusic` and `getMusicVolume`: the biome's track, the creative or underwa… |
| hook:music_layers | client | collect | — | The tracks to play over (or instead of) the music on this client, asked once a client tick: push a `MusicLayer` (a sound event, looped, and its volume, 0 to 1) for each. A layer eases to a n… |

## grindstone — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:grindstone_place | server | cancel | — | A grindstone at `pos` made its result after its inputs changed, for the server player `player` (UUID) and `player_entity_id` (`GrindstoneEvent.OnPlaceItem`, in `GrindstoneMenu.createResult`)… |
| hook:grindstone_take | server | cancel | — | The server player `player` (UUID) and `player_entity_id` took a grindstone's result at `pos` (`GrindstoneEvent.OnTakeItem`, in its result slot's `onTake`): `take` holds the inputs, the exper… |

## neighbor — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:neighbor_changed | server | listen | block:state | An authoritative server is about to deliver `neighborChanged`. State and block IDs are valid in this level's registries for this call. The host is the level with its ticks, as vanilla's `nei… |
| hook:neighbor_notify | server | cancel | — | The block at `pos` (`state`) is about to tell its neighbours it changed (NeoForge's `BlockEvent.NeighborNotifyEvent`): at `ServerLevel.updateNeighborsAt`, which notifies all six sides (`skip… |

## xp — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:xp_orb_targeting | server | listen | — | An experience orb looks for a player to follow (NeoForge's `XpOrbTargetingEvent`, `ExperienceOrb.followNearbyPlayer`), on a server. `following` starts as the default: the nearest living play… |
| hook:xp_repair_ratio | server | listen | item:stack | `IItemExtension.getXpRepairRatio`: the durability points Mending restores to `stack` per point of experience, where `ExperienceOrb.repairPlayerItems` repairs the damaged Mending item it pick… |

## experience — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:experience_orb_can_merge | server | listen | — | Whether the experience orb `into` takes the orb `from` in (vanilla's `ExperienceOrb.canMerge`): the same value, and ids a multiple of 40 apart. Asked for each pair whose boxes meet, when an … |
| hook:experience_orb_merge | server | cancel | — | The experience orb `into` (`into_value` points, `into_count` orbs) is about to take `from` (`from_value` points, `from_count` orbs) in, after `experience_orb_can_merge` said yes (`from` is 0… |

## makes — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:makes_open_trapdoor_above_climbable | both | listen | block:state | Whether an open trapdoor above the block state this part is attached to climbs like a ladder (`IBlockExtension.makesOpenTrapdoorAboveClimbable`, which `LivingEntity.onClimbable` asks of the … |
| hook:makes_piglins_neutral | server | listen | item:stack | NeoForge's `IItemExtension.makesPiglinsNeutral`: does `stack`, worn by `wearer`, keep calm piglins from targeting it, as gold armour does (`PiglinAi.isWearingSafeArmor`)? `neutral` arrives w… |

## crop — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:crop_grow_post | server | listen | — | A crop-like block grew (NeoForge's `CropGrowEvent.Post`). `original_state` is the block before it grew and `state` what is at `pos` now. Sugar cane reports the new cane above it, and kelp an… |
| hook:crop_grow_pre | server | listen | — | A crop-like block at `pos` is about to grow on a random tick (NeoForge's `CropGrowEvent.Pre`): crops, stems, nether wart, cocoa, sweet berries and bamboo at their own position; cactus and ch… |

## may — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:may_place_on | server | replace | block:state | On an authoritative server, `VegetationBlock.mayPlaceOn` for the plant `state` on `ground` at `ground_pos`, before the plant answers it: the blocks a mod plant (one whose template is a vanil… |
| hook:may_place_on_v2 | server | replace | block:state | `may_place_on` again, for the world generation of the server: while a feature places the plant `state` on `ground` at `ground_pos`, its parts answer `may` here, and the soil's parts answer `… |

## component — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:component_hover | client | cancel | — | `GuiGraphicsExtractor.componentHoverEffect`: the hover of the text component under the cursor, about to be drawn, in the chat, a book or a dialog. `hover` is the component's hover action: it… |
| hook:component_types | both | collect | — | Register namespaced NBT component types before content loads. |

## custom — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:custom_click_action | server | cancel | — | NeoForge's `CustomClickActionEvent`: a server player's client sent a `custom` click action (a dialog button or a text component's click event): its id and optional payload. Vanilla only logs… |
| hook:custom_spawner_tick | server | listen | — | `CustomSpawner.tick` for a spawner a mod added with `modify_custom_spawners`: the level `dimension` ticks the spawner `key`, once per tick in the list's order, with `spawn_enemies` as `Serve… |

## tick — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tick_block | server | cancel | block:state | An authoritative server's `ServerLevel.tickBlock` is about to run a due scheduled tick of the block `state` at `pos` (`BlockState.tick`): the block is still the one the tick was scheduled fo… |
| hook:tick_target_millis | client | listen | — | How many milliseconds a client tick lasts (`Minecraft.getTickTargetMillis`, the target the window's `DeltaTracker.Timer` divides the frame's time by): `millis` comes in as vanilla's (50 at 2… |

## dragon — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:dragon_egg_form | server | cancel | — | The Ender Dragon fight is about to place its first dragon egg at `pos`. Set `cancel` to leave the block unchanged. Server-side. |
| hook:dragon_fight_won | server | replace | — | The Ender Dragon fight is won (`EnderDragonFight.setDragonKilled`), on every win, not only the first. `pos` is where its dragon egg forms, `won_before` whether the fight was won before, and … |

## modify — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:modify_custom_spawners | server | listen | — | NeoForge's `ModifyCustomSpawnersEvent`: the level `dimension` is about to tick its custom spawners for the first time. `spawners` is the list `ServerLevel` ticks, in order, and it starts wit… |
| hook:modify_default_components | both | collect | — | NeoForge 26.3's ModifyDefaultComponentsEvent: set or remove entries in `components`, the default component map for `item`, including vanilla items. Asked once per item after registries freez… |

## container — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:container_loot_filled | server | collect | — | Horizon addition: no NeoForge counterpart. Fired once per container fill, each half of a double chest separately, on the rolled list in roll order before shuffle, splitting and slot placemen… |
| hook:container_opened | server | cancel | — | A player opens one of the game's own menus (`ServerPlayer.openMenu`; the job of NeoForge's `PlayerContainerEvent.Open`, which comes after the menu is open and cannot stop it): `kind` is the … |

## chat — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:chat_recipient | server | cancel | — | A public chat line from `sender` (`sender_name`) is about to reach the placed player `recipient`: a player's chat after `server_chat` let it through, or a `/say` or `/me` (signed or not). `m… |
| hook:chat_suggestion_applied | client | listen | — | `chat_suggestion_applied(original, start, end, suggestion, input)` reports a chat completion after Tab or a click. The range is in UTF-16 units of the list's original input, including when c… |

## vault — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:vault_change_state | server | listen | — | A vault at `pos` changed to `state`. Its block state is updated. Server-side. |
| hook:vault_loot | server | listen | — | A vault at `pos` is about to eject a loot item. |

## state — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:state_at_viewpoint | client | collect | block:state | The block state the camera at `viewpoint` sees of the block `state` at `pos` (`IBlockExtension.getStateAtViewpoint`), so a partial fluid block, a tank or a waterlogged mod block can show und… |
| hook:state_for_placement | server | replace | block:state | A block is about to take the state it is placed in (`Block.getStateForPlacement(BlockPlaceContext)`), `state` the block's own default state. Answer only for your blocks: put the state you wa… |

## projectile — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:projectile_impact | server | cancel | — | A projectile hit something (NeoForge's `ProjectileImpactEvent`, posted where vanilla's projectile has found what it meets, before the hit acts): `projectile` (its entity id) of type `kind` (… |
| hook:projectile_launch | server | listen | — | A server projectile was added to the level. `player` is set only for a player launch; other sources have an empty `name`. |

## arrow — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:arrow_loose | server | cancel | — | NeoForge's `ArrowLooseEvent`: the player releases a bow `stack` with `has_ammo` and `charge` ticks held. Change `charge` or set `canceled` to prevent the shot; negative charge also prevents … |
| hook:arrow_nock | server | cancel | — | A player is about to nock `bow` with `hand` (`BowItem.use`, NeoForge's `ArrowNockEvent`): `has_ammo` is whether `getProjectile` found ammunition or the player is in creative. Set `cancel` to… |

## beacon — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:beacon_color_multiplier | both | collect | block:state | The colour the block `state` at `pos` gives the beam of the beacon at `beacon_pos` (`IBlockExtension.getBeaconColorMultiplier`), asked as the beacon builds its beam sections one block at a t… |
| hook:beacon_state_change | server | listen | — | A beacon at `pos` activated or deactivated after its beam was checked. `active` says whether it now has a complete pyramid. Server-side. |

## note — 2

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:note_block_change | server | cancel | — | A player is tuning a note block on the authoritative server, not in client prediction. `context` gives its dimension, position, instrument and old note; `new_note` starts as vanilla's cycled… |
| hook:note_block_play | server | cancel | — | The note block at `pos` is about to play (NeoForge's `NoteBlockEvent.Play`, in `NoteBlock.playNote`), once a block above no longer mutes it. `player` and `player_entity_id` name the player w… |

## tab — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tab_complete | server | collect | — | A guest asked to complete `command`; owned API `Suggestion` records may be added to or filtered from `suggestions`. `range` is the replaced byte range. The game snapshots completions only wh… |

## release — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:release_using | both | listen | item:stack | `Item.releaseUsing` of `stack`: `entity` let it go with `time_left` ticks of its `use_duration` left, so it was held for `duration - time_left` (a bow-like item shoots by that charge). Set `… |

## spread — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:spread_players_teleport | server | cancel | — | A server entity is about to be placed by `/spreadplayers` (NeoForge's `EntityTeleportEvent.SpreadPlayersCommand`, vanilla's `SpreadPlayersCommand.setPlayerPositions`): once per entity, after… |

## station — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:station_closing | server | collect | — | A workstation `PlayerRef::open_station` opened is closing for `player` (UUID): the player closed it, it was no longer valid or another menu replaced it. `window` is the id `open_station` ret… |

## hurt — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hurt_enemy | server | listen | item:stack | A player's hit landed on the mob `entity` of type `kind` (`minecraft:zombie`), holding `stack`: where `Item.hurtEnemy` is called, before the post-attack enchantments and the weapon's wear. I… |

## resource — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:resource_pack_status | server | listen | — | A server player's client answered a resource pack in play (vanilla's `ServerboundResourcePackPacket`): `status` is `Action`'s number, 0 successfully loaded, 1 declined, 2 failed download, 3 … |

## dispenser — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:dispenser_acts | server | replace | — | A dispenser at `pos` in `dimension`, facing `facing`, is about to act on `stack` (`DispenserBlock.getDispenseMethod`), once per dispenser action on the authoritative server (not droppers). I… |

## enchantment — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:enchantment_level_set | server | listen | — | An enchanting table at `pos` drew the level of one offer (`EnchantmentMenu.slotsChanged`, after `getEnchantmentCost`): `offer` holds the server player whose table it is, the row (0 to 2), th… |

## window — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:window_resize | client | listen | — | After a window resize or applying a changed GUI scale, fullscreen, or Unicode font setting. `width` and `height` are physical pixels; `gui_width` and `gui_height` are scaled GUI pixels. Fire… |

## affect — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:affect_neighbors_after_removal | server | collect | block:state | `Block.affectNeighborsAfterRemoval` for a mod's block: an authoritative server removed the block `state` from `pos` (`moved`: a piston pushed it) and has run its template class's own updates… |

## animal — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:animal_tame | server | cancel | — | The player `tamer` (UUID) and `tamer_entity_id` is about to tame the mob `entity` of `kind` (`AnimalTameEvent`): its taming roll succeeded (a wolf's bone, a cat's fish, a parrot's seeds or a… |

## hotbar — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hotbar_attack_indicator_progress | client | listen | — | Change the hotbar attack indicator's progress for this frame. `progress` starts at the local player's attack strength at partial tick 0. The HUD uses values from 0 through 1, with 1 hiding t… |

## compost — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:compost_item | server | listen | — | A player added a compostable item to the composter at `pos`. |

## food — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:food_level_changed | server | cancel | — | The food level of the server player `player` (`name`) is about to change from `from` to `to` (Bukkit's `FoodLevelChangeEvent`): eating, hunger and saturation effects, the exhaustion that cos… |

## fill — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:fill_bucket | server | cancel | — | A player fills (`stack` an empty bucket) or empties a bucket at `pos`: `BucketItem.use`, where it asks `Level.mayInteract`. Set `canceled` and the bucket does nothing. Server-side, for every… |

## sculk — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sculk_bloom | server | listen | — | A sculk catalyst at `pos` has begun blooming after taking experience. The catalyst block state has changed. Server-side. |

## damage — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:damage_item | server | cancel | item:stack | `IItemExtension.damageItem`: the wear `stack` is about to take (`ItemStack.hurtAndBreak`: a tool that mines or hits, armour that takes a hit, a shield, a rod, an elytra, a tool a dispenser u… |

## validate — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:validate_tickets | server | listen | — | `dimension`'s level has loaded the saved chunk tickets of `controller` (NeoForge's `LoadingValidationCallback.validateTickets`), before its first tick and after `level_load`, once for each o… |

## vanilla — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:vanilla_game_event | server | cancel | — | A vanilla game event is about to reach its listeners (NeoForge's `VanillaGameEvent`, vanilla's `Level.gameEvent`): every event, in `dimension`. `event` is its id (`minecraft:step`), `pos` wh… |

## village — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:village_siege | server | cancel | — | A village siege found a spawn position on the server. Set `canceled` to stop the siege. There is one siege per dimension. |

## interaction — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:interaction_key_mapping_triggered | client | cancel | — | An interaction mapping is about to act on the tick's crosshair target. `attempt` distinguishes a queued press from held use or mining. Use asks for each hand tried, main first. Cancelling th… |

## difficulty — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:difficulty_changed | server | listen | — | The server's difficulty changed, from `from` to `to` (`peaceful`, `easy`, `normal`, `hard`; NeoForge's `DifficultyChangeEvent`). It is vanilla's `MinecraftServer.setDifficulty`, which `/diff… |

## moisture — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:moisture_change | server | cancel | — | Farmland at `pos` is about to change moisture from `from` to `to`. Set `cancel` to keep its old moisture. Server-side. |

## rotate — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:rotate | server | collect | block:state | A structure template is about to place the block `state` at `pos` turned by `rotation` (`IBlockExtension.rotate`, where vanilla runs `state.mirror(mirror).rotate(rotation)`): `state` is alre… |

## export — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:export_ended | client | listen | — | A mod-started video export ended. `frames` counts complete output frames. Heard once after `export_status` is terminal and `export.json` has been published or its publication has failed, bee… |

## teleport — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:teleport_command | server | cancel | — | A server entity is about to be teleported by `/tp` or `/teleport` (NeoForge's `EntityTeleportEvent.TeleportCommand`, in `TeleportCommand.performTeleport`, once per teleported entity): `dimen… |

## texture — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:texture_atlas_stitched | client | listen | — | An atlas was stitched and published (`TextureAtlasStitchedEvent`): `atlas` names it. Fires once per atlas, the blocks' first and then the GUI's, on the first load before `client_setup` and a… |

## empty — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:empty_contents | server | replace | item:stack | `IDispensibleContainerItemExtension.emptyContents`: `stack` (a bucket of a mod fluid, a jar, a canister) is about to be emptied at `pos`, by `player` (the acting player) who clicked `hit` (t… |

## model — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:model_baking_completed | client | listen | — | Every model of a resource load is baked and published (`ModelEvent.BakingCompleted`): the block and item models and the standalone ones mods asked for (`standalone_models`), in the store `mo… |

## command — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:command | client | cancel | — | A command the local player typed or clicked in chat, without its slash, before the server and Horizon's commands see it: set `ran` when the mod ran it. Client-side: a server never asks, not … |

## time — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:time_skip | server | cancel | — | The overworld clock is about to jump, from sleep or `/time`. Set `cancel` to keep `from`. |

## minimap — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:minimap | client | replace | — | The minimap a native mod shows: set `minimap` when it is none yet. |

## scheduled — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:scheduled_task | server | listen | — | A task a mod scheduled with `schedule_task` is due, at the start of the server tick it was due on, after `server_tick`'s start phase, in the order the tasks were scheduled. `id` is the id `s… |

## key — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:key_mapping_pre | client | cancel | — | A physical key or mouse button bound to the gameplay mapping `mapping` (`key.jump`, `key.attack`...) changes state while playing, before the game acts on it. `pressed` is true for a press (a… |

## tnt — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tnt_primed | server | cancel | — | TNT at `pos` is about to be lit (primed): a flint and steel or a fire charge on it, fire burning it, a redstone signal, an arrow, or a dispenser's flint and steel or TNT item. `player` is th… |

## fall — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:fall_on | server | collect | block:state | An entity landed on a block state this part is attached to (`Block.fallOn`), after falling `event.distance` blocks. `event.damage` is the fall damage the entity calculated, before hurt handl… |

## bucket — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:bucket_empty | server | cancel | — | A server player empties a bucket at `pos` (`fluid`: `minecraft:water`, `minecraft:lava`, `minecraft:powder_snow`; a fish or axolotl bucket empties `minecraft:water`): where `BucketItem.use` … |

## sprite — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sprite_source | client | collect | — | An entry of an atlas definition whose `type` a mod registered (`register_sprite_sources`, vanilla's `SpriteSource.run`), asked at the entry's place in the definition's `sources`, each time t… |

## viewed — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:viewed_level_sound | client | listen | — | A sound of a level the server opened for viewing (arismoko/horizon#3716) reached this client, and the client asks where in the player's own level to play it. `level` is the viewed level's ha… |

## wind — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:wind_burst | server | collect | — | Before a wind burst interacts with blocks, `wind_burst(dimension, center, blocks)` receives the shuffled candidate positions. Remove positions to spare those blocks; entity knockback and the… |

## weak — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:weak_changes | server | collect | block:state | Whether this block receives block entity changes through an adjacent conductor. Starts false. |

## random — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:random_tick | server | cancel | block:state | An authoritative server's `ServerLevel.tickChunk` is about to random-tick the block `state` at `pos` (`BlockState.randomTick`): only blocks that tick randomly, a mod's as its vanilla templat… |

## whitelist — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:whitelist_state_update | server | listen | — | The dedicated server's whitelist changed to `enabled`. |

## sleep — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sleep_finished_time | server | cancel | — | Enough players have slept through the night in level `dimension` and the clock is about to move to the morning (NeoForge's `SleepFinishedTimeEvent`, vanilla's `ServerLevel.tick` when it move… |

## movement — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:movement_input | client | listen | — | Local player movement input, after reading it and before applying it. All seven keys are independent; opposing direction keys cancel. If any direction key changes, its keyboard direction rep… |

## levels — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:levels_reset | server | listen | — | The Overworld, the Nether and the End were regenerated by a mod's `RuntimeLevels::reset_vanilla`, after their terrain was removed, with the new seed already in effect; they open from it the … |

## break — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:break_block | server | cancel | — | A player breaks the block `state` at `pos`, once the game allowed it (the held item can break blocks, the debug stick didn't take the click): where `ServerPlayerGameMode.destroyBlock` starts… |

## panel — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:panel_event | client | listen | — | The player did `event` on mod `mod_id`'s panel (`native_panel_items`): act on it when it is yours. |

## visuals — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:visuals | client | listen | — | The world frame's local, world-space rim and colored-light sources. Push requests; Horizon validates and limits them before rendering. Called only while a world is visible. |

## shader — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:shader_params | client | listen | — | The values native mods hand their shader packs in this frame, `partial` ticks past the last tick (0 to 1): a pack's WGSL reads them as `frame.mods` (eight `vec4<f32>`). Write the slots your … |

## weather — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:weather_change | server | cancel | — | The server changed its weather parameters. `raining` and `thundering` are the requested final states. Set `cancel` to keep the previous weather parameters. Server-side. |

## console — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:console_line | server | listen | — | A line the server logged (what its console prints and `logs/latest.log` keeps): `level` is `INFO`, `WARN` or `ERROR`, `thread` the thread it names (`Server thread`), `message` the line witho… |

## has — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:has_analog_output | server | collect | block:state | `BlockState.hasAnalogOutputSignal`: set `output` for a block of yours that comparators read (how full or far along it is, as a composter's level), so they ask `analog_output`. Asked from ins… |

## baby — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:baby_entity_spawn | server | cancel | — | Two animals bred and a baby is about to be made (NeoForge's `BabyEntitySpawnEvent`, vanilla's `Animal.spawnChildFromBreeding`): `parent` and `partner` are entity ids, `player` and `player_en… |

## minecart — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:minecart_pass | server | listen | block:state | A minecart passed over a rail block state this part is attached to (the moment `AbstractMinecart` calls `activateMinecart` on an activator rail, for every rail; Forge's `IBaseRailExtension.o… |

## sponge — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sponge_absorb | server | listen | — | A sponge at `pos` absorbed water and became wet. Server-side. |

## falling — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:falling_tick | server | listen | block:state | A falling block of `state` ticked and is still in the air (`IFallableExtension.fallingTick`): `entity` is the falling block, and `pos` the block it is in (`Entity.blockPosition`) after its m… |

## arm — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:arm_pose_transform | client | listen | — | Apply a registered pose (`HumanoidModel.ArmPose`'s transformer). Asked only for a selected registered pose, once per model and arm during humanoid extraction, in vanilla's physical-arm appli… |

## instantiate — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:instantiate_block_state_definition | client | collect | — | A blockstate file whose `neoforge:definition_type` a mod registered (`register_block_state_models`) is read: push a `BlockStateModelPick` for each state of `states` that draws a model, or on… |

## hears — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hears_projectile_impacts | server | collect | — | Whether a mod hears projectiles' impacts (`native_projectile_impact`): set `hears`. Asked once a server tick before the projectiles fly; only then does the tick keep the copy of each flying … |

## remove — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:remove_block | server | replace | block:state | Choose the state left by removing your block. Return a state in `answer` to replace vanilla's fluid block (air when dry), or leave it unanswered. Only the removed block's Part is asked, on t… |

## highlight — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:highlight_tip | client | listen | item:stack | NeoForge's `IItemExtension.getHighlightTip`: the name drawn above the hotbar when `stack` is selected. `name` arrives with what `Hud.extractSelectedItemName` draws (the hover name in its rar… |

## contained — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:contained_fluid | client | listen | item:stack | The fluid a stack of a mod's own container item holds, as its `neoforge:fluid_container` item model draws it (`FluidUtil.getFirstStackContained`): `fluid` arrives `None` (holds none); set it… |

## potential — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:potential_spawns | server | cancel | — | Possible natural spawns at a server position (NeoForge's `LevelEvent.PotentialSpawns`, `NaturalSpawner.mobsAt`). Mods may add or remove entries, or cancel to make the list empty. Mods can re… |

## sign — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sign_changed | server | cancel | — | A player finished editing a sign: `ServerGamePacketListenerImpl.updateSignText` has taken their update packet and every check has passed (they were editing that sign, within reach, the sign … |

## recipes — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:recipes_received | client | listen | — | The server's recipes of `recipe_types` arrived (NeoForge's `RecipesReceivedEvent`): from now on the recipe helpers (`native_recipes`, `native_recipes_of_type`) give the server's recipes of t… |

## consume — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:consume_effect | server | listen | — | A consumable's effect of a mod's own kind: the item's `on_consume_effects` entry is of a type in a namespace of its own, and the loader kept it for this call. The kind and the definition pay… |

## farmland — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:farmland_trample | server | cancel | — | Called on the server before a landing converts farmland to its base block. It is given the loop `context` of the side that ticks the entity (its registries, settings and mod list); it fires … |

## registered — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:registered_player_command | server | cancel | — | A player submitted a command whose root appears in the mod command tree and whose root permission the player meets. The player's state is in place. This runs before argument parsing, so list… |

## critical — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:critical_hit | server | listen | — | NeoForge's `CriticalHitEvent`: a player's melee hit on a living `target_kind` (`minecraft:zombie`, `minecraft:armor_stand`) that deals damage, where `Player.attack` decides whether it is cri… |

## emissive — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:emissive | client | collect | — | At most 32 pairs of already-loaded base and transparent overlay sprites. Per-pixel alpha in the overlay marks full-bright material, without illuminating the surrounding block or changing gam… |

## permissions — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:permissions_changed | server | cancel | — | NeoForge's `PermissionsChangedEvent`: the operator list is about to give player `player` (`name`) the permission level `new` in place of `old`, through `PlayerList.op` (`/op`, the console's … |

## attack — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:attack_entity | server | cancel | — | A player attacks the entity `entity` (`Entity.getId`) of type `kind` (`minecraft:item_frame`, `minecraft:cow`, `minecraft:player`) standing at `pos` in the level `dimension` (a `&str`): `Ser… |

## crafter — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:crafter_craft | server | listen | — | A crafter at `pos` completed recipe `recipe`. |

## spawn — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:spawn_change | server | listen | — | The world's spawn point changed to `pos` and `angle`. |

## zoom — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:zoom | client | replace | — | The zoom a native mod asks for, applied while playing (the spyglass's own view wins): set `zoom` when it is none yet. |

## pre — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:pre_remove_side_effects | server | collect | block_entity:entity | `BlockEntity.preRemoveSideEffects` of a mod's block entity: an authoritative server is removing `entity` from `pos`, where the block `state` stood, and its updates may have side effects (not… |

## perform — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:perform_bonemeal | server | listen | block:state | `BonemealableBlock.performBonemeal` for a block that answered `is_valid_bonemeal_target` and whose `is_bonemeal_success` said yes: grow it here, `state` its state at `pos`. The meal is used … |

## creator — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:creator_mod_id | both | collect | item:stack | `IItemExtension.getCreatorModId`: the mod that made `stack`, which a recipe viewer or tooltip names, instead of the mod that registered its item. `mod_id` arrives as the item id's namespace;… |

## friction — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:friction | both | listen | block:state | The friction of a block state this part is attached to (`IBlockExtension.getFriction`) is being read for the entity on it; vanilla's values are 0.6 for most blocks, 0.98 for ice, packed ice … |

## fire — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:fire_odds | server | replace | block:state | On an authoritative server, how fire treats the block `state` at `pos` (`FireBlock.setFlammable(block, igniteOdds, burnOdds)`), asked from its side `face`, the one that faces the fire or the… |

## input — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:input_key | client | listen | — | A key event after handling, the window's or the control socket's `key` (one press, then one release for a tap), including repeats and consumed shortcuts (`InputEvent.Key`). `key` is vanilla'… |

## connects — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:connects_to | server | collect | block:state | Whether a fence, wall, or iron bars or pane of yours connects a side: set `connected` to say whether the block `state` at `pos` connects toward `neighbour`, the state beside it, `direction` … |

## bake — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:bake_model_loader | client | collect | — | A model whose `loader` a mod registered (`register_model_loaders`) is baked: push its quads to `quads` for a loader your mod owns. `config` is the model's JSON object converted to a `Tag`, a… |

## extend — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:extend_poi_types | server | collect | — | Add block states to an existing POI type (NeoForge `ExtendPoiTypesEvent`): a mod's bed to `minecraft:home`, its workstation to `minecraft:armorer`. Asked once the block registry is resolved,… |

## creative — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:creative_slot | server | cancel | — | A creative-mode player sets a slot of their inventory from the creative screen (`ServerGamePacketListenerImpl.handleSetCreativeModeSlot`): `slot` is the inventory menu's slot (5 to 8 armour,… |

## respawn — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:respawn_position | server | collect | block:state | Where a player whose respawn point is the block `state` at `pos` stands up when they respawn there (`IBlockExtension.getRespawnPosition`), or that they can't respawn there. `entity_type` is … |

## default — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:default_components_bound | both | listen | — | Items' default components are bound and readable (NeoForge's `DefaultDataComponentsBoundEvent`); `cause` says how, as `tags_updated`'s does. The place to build or rebuild caches derived from… |

## broadcast — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:broadcast_message | server | cancel | — | A server broadcast line is about to be logged and sent. Change `line` or set `cancel` to drop it. |

## submit — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:submit_custom_geometry | client | listen | — | Submit unlit geometry after particle submission, before opaque rendering (NeoForge 26.3 `SubmitCustomGeometryEvent`, vanilla `LevelRenderer.submitFeatures`). Client-only, noncancellable. `vi… |

## stateful — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:stateful_block_entity | both | listen | block_entity:block | Opt a block with a registered block entity type into state-aware creation. Asked once per block when a level's immutable factory ownership table is built. Set true and never clear an earlier… |

## effect — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:effect_particle_modification | server | listen | — | NeoForge's `EffectParticleModificationEvent`, vanilla's `LivingEntity.updateSynchronizedMobEffectParticles`: asked for each active effect `effect` of the living entity `entity` (a [`LivingRe… |

## cauldron — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:cauldron_level_changed | server | cancel | — | On an authoritative server, a cauldron at `pos` is about to change fill level from `from_level` to `to_level` for `reason`. Set `cancel` to leave it unchanged. |

## dimension — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:dimension_transition_screen_draw | client | listen | — | Draw the complete selected loading screen with its GUI drawing context. `screen` is the id registered at startup; ignore ids you do not own. `progress` is the integrated server's smoothed pr… |

## enderman — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:enderman_anger | server | cancel | — | `player` stares at `enderman` (NeoForge's `EndermanAngerEvent`, at the end of `Enderman.isBeingStaredBy`): the look is within the enderman's cone, in line of sight, and no carved pumpkin hid… |

## tags — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tags_updated | both | listen | — | Tags changed, and what depends on them should be rebuilt (NeoForge's `TagsUpdatedEvent`); `cause` says how. The place to drop caches derived from the data and to rebind what depends on it. `… |

## flip — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:flip_frame | client | listen | — | Once for each frame presented, in a world or not, after that frame's `render_frame_post` (NeoForge's `FlipFrameEvent`): the place to rotate per-frame GPU data. Not cancellable. A frame that … |

## campfire — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:campfire_start | server | listen | — | An item was placed on a campfire at `pos` and began cooking. |

## update — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:update_shape | server | replace | block:state | An authoritative server is about to compute the state the block `state` at `pos` takes now that its neighbour in `direction` is `neighbour` (`BlockBehaviour.updateShape`). `state` may not be… |

## adjacent — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:adjacent_block_path_type | server | replace | block:state | The optional contribution of the neighbour `event.state` at `event.pos` (`IBlockExtension.getAdjacentBlockPathType`). `event.path_type` is that neighbour's own classified type, not the node'… |

## ignited — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:ignited_by_lava | server | replace | block:state | On an authoritative server, whether lava sets fire beside the block `state` at `pos` (`LavaFluid.isFlammable`, the only reader of `BlockStateBase.ignitedByLava`), asked from its side `face`,… |

## clone — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:clone_item_stack | server | replace | block:state | `BlockBehaviour.getCloneItemStack`, asked by `ServerGamePacketListenerImpl.handlePickItemFromBlock`. `include_data` is true for a creative player picking with Ctrl. Leave `stack` unset to ke… |

## screenshot — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:screenshot | client | cancel | — | An F2 screenshot has been read back, before either PNG is written (`ScreenshotEvent`). Runs on the client thread with a `ClientHost`. `image` is the in-memory frame (`getImage`): RGBA8, top … |

## analog — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:analog_output | server | collect | block:state | `BlockState.getAnalogOutputSignal`: the signal a comparator reads from the block `state` at `pos`, `face` the side that touches the comparator (or the conductor in front of it). `output` hol… |

## health — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:health_hud | client | replace | — | The player-health HUD rows, once a frame the HUD draws them (`HealthHud::layout`, not under F1): `inputs` carries the health, food, air and vehicle state the layout reads, `wi`/`hi` the scre… |

## crafting — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:crafting_remainder | server | listen | item:stack | NeoForge's `IItemExtension.getCraftingRemainder(ItemStack)`: what `stack` leaves when consumed by crafting, furnace fuel or brewing. `remainder` arrives holding the item's data remainder. Re… |

## alter — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:alter_ground | server | collect | — | A tree's `alter_ground` decorator (`AlterGroundDecorator.place`, the podzol under a big spruce) is about to turn the ground around `positions`: the lowest of its trunk or roots (`logs` if it… |

## toast — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:toast_add | client | cancel | — | A client toast is about to enter its queue (`ToastAddEvent`). Return `Flow::Cancel` to discard only this candidate, before slot allocation, animation or sound. `kind` identifies its family; … |

## pickup — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:pickup_xp | server | cancel | — | Before `player` picks up orb `orb` in `dimension`. Mutations to `value` and `count` take effect only when not canceled; value is clamped to 1..=i32::MAX and count to at least one. Canceling … |

## items — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:items | both | collect | — | Items this mod adds, declared in code (NeoForge's `DeferredRegister.Items`), as `blocks` declares blocks: a `mod_api::Item` per item, a content mod's `data/<id>/horizon/item/<path>.json` (a … |

## biome — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:biome_colors | client | listen | — | Change the colours of `biome` (`minecraft:plains`) on this client: the grass, foliage (leaves, vines), dry foliage (leaf litter) and water tints, 0xRRGGBB, as its biome file and the colormap… |

## light — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:light_emission | both | replace | block:state | The light the block `state` emits at `pos` in `dimension` (`IBlockExtension.getLightEmission`), for a block that declares `dynamic_light: true`. The declaration is per block, not per state a… |

## sweep — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:sweep_attack | both | cancel | — | NeoForge's `SweepAttackEvent`: a player's damaging melee hit on a `target` (`minecraft:zombie`, `minecraft:oak_boat`) is about to sweep or not, after `critical_hit`. `vanilla_sweep` is `Play… |

## thunder — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:thunder_change | server | cancel | — | The server changed its thunder state through `/weather`. Set `cancel` to keep the previous thunder state and timer. Server-side. |

## run — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:run_mod_command | server | cancel | — | Execute a parsed mod command after permission checks and argument resolution. Return `Flow::Cancel` when handled. `source` identifies origin and permission, independent of `execute as`. Feed… |

## general — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:general_entity_tick | server | listen | entity:kind | The authoritative tick of one general entity row of type `kind` (`mymod:robot`), with ID `entity`, in the server level's entity phase: `ServerLevel.tickNonPassenger`'s `entity.tick()` for a … |

## contents — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:contents_changed | server | listen | block:state | A server-only, non-cancellable backing-block notice at Container.setChanged / BlockEntity.setChanged, after the write and before dirty/comparator updates. Game-held vanilla container transac… |

## tool — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:tool_modified_state | both | cancel | block:state | The state the block `state` becomes under a tool action (`IBlockExtension.getToolModifiedState`: an axe's strip, scrape or wax-off, a shovel's flatten or douse, a hoe's till), asked of the b… |

## lightning — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:lightning_strike | server | cancel | — | A server lightning bolt is about to be created. `cause` is `weather`, `trident`, `command` or `mod` (a native mod's `strike_lightning`); `player` is the responsible player when known. Set `c… |

## finalize — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:finalize_spawn | server | cancel | — | NeoForge's `FinalizeSpawnEvent`: the new mob of type `kind` is at `pos` and `Mob.finalizeSpawn` (equipment, attributes, variants, the class's own setup) is about to run for `reason`. `spawne… |

## firework — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:firework_explode | server | listen | — | A firework rocket completed its explosion effects. |

## blocks — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:blocks | both | collect | — | Blocks this mod adds, declared in code rather than one file each (NeoForge's `DeferredRegister.Blocks` drained by `RegisterEvent`): push a `mod_api::Block` per block, the same declaration a … |

## build — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:build_creative_mode_tab_contents | client | collect | — | The stacks a mod adds to the creative tab `tab` (`minecraft:ingredients`, or another mod's `<mod id>:<name>`) while the tabs' contents are built (NeoForge's `BuildCreativeModeTabContentsEven… |

## framerate — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:framerate_limit | client | listen | — | The frame rate this window is about to be held to: Max Framerate after the inactivity throttle and Battery Mode (260 is unlimited). `focused` is whether the window has focus, `minimized` whe… |

## smoke — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:smoke_source | server | replace | block:state | On an authoritative server, `CampfireBlock.isSmokeSource` for the block `state` under a campfire, as the campfire is placed or the block under it changes: `Some(true)` for your own blocks ma… |

## datapack — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:datapack_sync | server | collect | — | Collect recipe types once the joining player exists, after admission and before that player's recipes are sent. On reload, asked once per online player, at most once per player per reload, b… |

## hand — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:hand_drawn | client | listen | — | The first-person hand is drawn (see [`HandDrawn`]), on every frame [`world_drawn`] runs, with no hand too. |

## target — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:target_hit | server | listen | — | A projectile hit the target block at `pos`, which now has `strength` output power. Server-side. |

## bell — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:bell_ring | server | cancel | — | On an authoritative server, a bell at `pos` is about to ring. Set `cancel` to stop the ring and its raider reveal. |

## setting — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:setting_changed | client | listen | — | The player changed setting `key` of mod `mod_id` on its page in Options > Mods (`Registrar::register_setting`); the new value is kept already, so read it with `setting_bool` and its siblings… |

## calculate — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:calculate_player_turn | client | listen | — | The mouse sensitivity and cinematic camera option a grabbed player's mouse turn reads this frame (`MouseHandler.turnPlayer`). Change either for this turn only; the options are unchanged. Cli… |

## bonemeal — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:bonemeal | both | cancel | — | `BonemealEvent`: bone meal from `stack` used on the block `state` at `pos` (`BoneMealItem.growCrop`), by `player` or, when it is `None`, by a dispenser or a villager. `valid_bonemeal_target`… |

## leaves — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:leaves_decay | server | cancel | — | A non-persistent leaf block at distance 7 is about to decay at `pos`. Set `cancel` to keep it. Server-side. |

## standalone — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:standalone_models | client | collect | — | Models no blockstate names, registered once on the client before resources load. `models` collects plain namespaced file ids, baked unturned. `forms` collects rotated/UV-locked or combined d… |

## extract — 1

| id | side | contract | scope | doc (начало) |
|---|---|---|---|---|
| hook:extract_block_screen_effect | client | cancel | — | Before one of the first-person view's block overlays (`ScreenEffectRenderer`) is drawn, once a frame each is shown: `Block` with the view-blocking `state` at `pos` the camera is inside, `Wat… |

## Алфавитный индекс (для быстрого grep)

- hook:add_attribute_tooltips — client/listen
- hook:add_client_reload_listeners — client/listen
- hook:add_pack_finders — both/listen
- hook:add_section_geometry — client/listen
- hook:add_server_reload_listeners — server/listen
- hook:adjacent_block_path_type — server/replace [block]
- hook:affect_neighbors_after_removal — server/collect [block]
- hook:alter_ground — server/collect
- hook:analog_output — server/collect [block]
- hook:animal_tame — server/cancel
- hook:anvil_craft_post — server/listen
- hook:anvil_craft_pre — server/cancel
- hook:anvil_damaged — server/listen
- hook:anvil_update — both/cancel
- hook:apply_effect_tick — server/listen
- hook:apply_enchantments — server/listen [item]
- hook:arm_pose_transform — client/listen
- hook:armor_hurt — server/cancel
- hook:armor_stand_manipulate — server/cancel
- hook:arrow_loose — server/cancel
- hook:arrow_nock — server/cancel
- hook:attack_entity — server/cancel
- hook:baby_entity_spawn — server/cancel
- hook:bake_model_loader — client/collect
- hook:beacon_color_multiplier — both/collect [block]
- hook:beacon_state_change — server/listen
- hook:bell_ring — server/cancel
- hook:biome_colors — client/listen
- hook:block_break_progress_update — server/listen
- hook:block_burn — server/cancel
- hook:block_changed — server/listen
- hook:block_cook — server/listen
- hook:block_damage_abort — server/listen
- hook:block_dispense_armor — server/listen
- hook:block_drops — server/cancel
- hook:block_entity — both/replace [block_entity]
- hook:block_entity_client_tick — client/listen [block_entity]
- hook:block_entity_client_ticks — client/listen [block_entity]
- hook:block_entity_data_received — client/listen [block_entity]
- hook:block_entity_on_load — both/listen [block_entity]
- hook:block_entity_render_bounding_box — client/collect [block_entity]
- hook:block_entity_submit — client/listen [block_entity]
- hook:block_entity_tick — server/listen [block_entity]
- hook:block_entity_ticks — server/listen [block_entity]
- hook:block_entity_type_add_blocks — both/collect
- hook:block_entity_update_tag — server/replace [block_entity]
- hook:block_entity_view_distance — client/collect [block_entity]
- hook:block_fade — server/cancel
- hook:block_failed_dispense — server/listen
- hook:block_form — server/cancel
- hook:block_grow_feature — server/cancel
- hook:block_highlight — client/cancel
- hook:block_ignite — server/cancel
- hook:block_jump_factor — both/listen [block]
- hook:block_lock_check — server/cancel
- hook:block_path_type — server/replace [block]
- hook:block_receive_game — server/cancel
- hook:block_render_visibility — client/collect [block]
- hook:block_screen_effect_draw — client/listen
- hook:block_shear_entity — server/listen
- hook:block_signal — server/listen [block]
- hook:block_speed_factor — both/listen [block]
- hook:block_spread — server/cancel
- hook:block_step_on — server/listen
- hook:block_tool_modification — both/cancel
- hook:blocks — both/collect
- hook:bonemeal — both/cancel
- hook:bounce_on — server/collect [block]
- hook:bounce_restitution — both/collect [block]
- hook:break_block — server/cancel
- hook:brewing_complete — server/listen
- hook:brewing_fuel — server/listen
- hook:brewing_start — server/listen
- hook:broadcast_message — server/cancel
- hook:bucket_empty — server/cancel
- hook:build_creative_mode_tab_contents — client/collect
- hook:calculate_player_turn — client/listen
- hook:camera_distance — client/listen
- hook:camera_pose — client/listen
- hook:camera_roll — client/listen
- hook:camera_shake — client/listen
- hook:camera_submersion — client/listen
- hook:camera_type_cycle — client/listen
- hook:campfire_start — server/listen
- hook:can_be_connected_to — server/replace [block]
- hook:can_be_hydrated — server/replace [block]
- hook:can_continue_sleeping — server/replace
- hook:can_drop_from_explosion — server/replace [block]
- hook:can_eat — both/replace
- hook:can_entity_destroy — server/replace [block]
- hook:can_equip — both/listen [item]
- hook:can_fit_inside_container_items — both/listen [item]
- hook:can_grindstone_repair — both/listen [item]
- hook:can_harvest_block — both/collect [block]
- hook:can_perform_action — both/listen [item]
- hook:can_player_sleep — server/listen
- hook:can_stick_to — server/collect [block]
- hook:can_survive — server/replace [block]
- hook:can_survive_v2 — server/replace [block]
- hook:can_sustain_plant — server/replace [block]
- hook:can_sustain_plant_v2 — server/replace [block]
- hook:cauldron_level_changed — server/cancel
- hook:chat_recipient — server/cancel
- hook:chat_suggestion_applied — client/listen
- hook:chunk_load — server/listen
- hook:chunk_sent — server/listen
- hook:chunk_ticket_level_updated — server/listen
- hook:chunk_unload — server/listen
- hook:chunk_unwatch — server/listen
- hook:chunk_watch — server/listen
- hook:client_attack_target — client/cancel
- hook:client_chat — client/cancel
- hook:client_chat_received — client/cancel
- hook:client_chunk_load — client/listen
- hook:client_chunk_unload — client/listen
- hook:client_disconnecting — client/listen
- hook:client_information_updated — server/listen
- hook:client_level_load — client/listen
- hook:client_level_unload — client/listen
- hook:client_mining_predict — client/cancel
- hook:client_packet — client/listen
- hook:client_packet_send — client/cancel
- hook:client_pause_change_post — client/listen
- hook:client_pause_change_pre — client/cancel
- hook:client_player_change_game_type — client/listen
- hook:client_player_clone — client/listen
- hook:client_player_logging_in — client/listen
- hook:client_player_logging_out — client/listen
- hook:client_resources_reloaded — client/listen
- hook:client_setup — client/listen
- hook:client_stopped — client/listen
- hook:client_stopping — client/listen
- hook:client_tick_post — client/listen
- hook:client_tick_pre — client/listen
- hook:clone_item_stack — server/replace [block]
- hook:command — client/cancel
- hook:component_hover — client/cancel
- hook:component_types — both/collect
- hook:compost_item — server/listen
- hook:compute_fog_color — client/listen
- hook:compute_fov — client/listen
- hook:compute_fov_modifier — client/listen
- hook:config_loading — both/listen
- hook:config_reloading — both/listen
- hook:config_unloading — server/listen
- hook:connects_to — server/collect [block]
- hook:console_line — server/listen
- hook:consume_effect — server/listen
- hook:contained_fluid — client/listen [item]
- hook:container_loot_filled — server/collect
- hook:container_opened — server/cancel
- hook:contents_changed — server/listen [block]
- hook:crafter_craft — server/listen
- hook:crafting_remainder — server/listen [item]
- hook:create_fluid_source — server/listen
- hook:create_skull_models — client/collect
- hook:create_spawn_position — server/cancel
- hook:creative_slot — server/cancel
- hook:creator_mod_id — both/collect [item]
- hook:creeper_ignite — server/listen
- hook:creeper_power — server/listen
- hook:critical_hit — server/listen
- hook:crop_grow_post — server/listen
- hook:crop_grow_pre — server/listen
- hook:custom_click_action — server/cancel
- hook:custom_spawner_tick — server/listen
- hook:customize_boss_event_progress — client/cancel
- hook:customize_chat_overlay — client/listen
- hook:damage_item — server/cancel [item]
- hook:data_map_types — server/collect
- hook:data_maps_updated — both/listen
- hook:data_pack_files — server/collect
- hook:datapack_sync — server/collect
- hook:debug_entry_lines — client/collect
- hook:debug_renderer_draw — client/listen
- hook:default_components_bound — both/listen
- hook:difficulty_changed — server/listen
- hook:dimension_transition_screen_draw — client/listen
- hook:dispense_item — server/replace [item]
- hook:dispense_method — server/replace [block]
- hook:dispenser_acts — server/replace
- hook:dragon_egg_form — server/cancel
- hook:dragon_fight_won — server/replace
- hook:effect_particle_modification — server/listen
- hook:emissive — client/collect
- hook:empty_contents — server/replace [item]
- hook:enchant_effect — server/listen
- hook:enchant_item — server/listen
- hook:enchant_power_bonus — both/collect [block]
- hook:enchanted_block_loot — server/listen
- hook:enchanted_entity_loot — server/listen
- hook:enchantment_level_set — server/listen
- hook:ender_chest_opened — server/listen
- hook:ender_entity_teleport — server/cancel
- hook:ender_pearl_teleport — server/cancel
- hook:enderman_anger — server/cancel
- hook:entities_load — server/listen
- hook:entities_unload — server/listen
- hook:entity_break_door — server/listen
- hook:entity_breed — server/listen
- hook:entity_change_block — server/listen
- hook:entity_change_block_pre — server/cancel
- hook:entity_constructing — both/listen
- hook:entity_drop_item — server/listen
- hook:entity_enter_block — server/listen
- hook:entity_enter_love_mode — server/listen
- hook:entity_entering_section — both/listen
- hook:entity_inside — server/collect [block]
- hook:entity_interact — both/replace
- hook:entity_interact_specific — server/cancel
- hook:entity_invulnerability_check — both/listen
- hook:entity_join_level — server/cancel
- hook:entity_leave_level — server/listen
- hook:entity_mob_griefing — server/listen
- hook:entity_mount — server/cancel
- hook:entity_move — server/cancel
- hook:entity_outline — client/listen
- hook:entity_place — server/cancel
- hook:entity_portal — server/listen
- hook:entity_pose_change — server/listen
- hook:entity_shoot_bow — server/listen
- hook:entity_size — both/collect
- hook:entity_struck_by_lightning — server/cancel
- hook:entity_tame — server/listen
- hook:entity_teleport — server/listen
- hook:entity_tick_listened — server/collect
- hook:entity_tick_post — server/listen
- hook:entity_tick_pre — server/cancel
- hook:entity_toggle_glide — server/listen
- hook:entity_travel_to_dimension — server/cancel
- hook:entity_unleash — server/listen
- hook:exp_bottle — server/listen
- hook:exp_drop — server/replace [block]
- hook:experience_orb_can_merge — server/listen
- hook:experience_orb_merge — server/cancel
- hook:explosion_detonate — server/collect
- hook:explosion_knockback — server/collect
- hook:explosion_prime — server/listen
- hook:explosion_resistance — server/replace [block]
- hook:explosion_start — server/cancel
- hook:export_ended — client/listen
- hook:extend_poi_types — server/collect
- hook:extract_block_screen_effect — client/cancel
- hook:fall_on — server/collect [block]
- hook:falling_tick — server/listen [block]
- hook:farmland_trample — server/cancel
- hook:fill_bucket — server/cancel
- hook:finalize_spawn — server/cancel
- hook:fire_odds — server/replace [block]
- hook:firework_explode — server/listen
- hook:flip_frame — client/listen
- hook:fluid_flow — both/listen
- hook:fluid_level_change — server/cancel
- hook:fluid_place_block — server/cancel
- hook:fluid_rules — server/listen [fluid]
- hook:fluid_tick — server/cancel
- hook:fluid_tooltip — client/listen
- hook:food_level_changed — server/cancel
- hook:framerate_limit — client/listen
- hook:friction — both/listen [block]
- hook:furnace_burn — server/listen
- hook:furnace_extract — server/listen
- hook:furnace_smelt — server/listen
- hook:furnace_start_smelt — server/listen
- hook:game_rule_changed — server/listen
- hook:game_shutting_down — both/listen
- hook:gather_effect_screen_tooltips — client/listen
- hook:gather_skipped_attribute_tooltips — client/listen
- hook:general_entity_tick — server/listen [entity]
- hook:get_arm_pose — client/replace
- hook:get_enchantment_level — both/listen
- hook:get_enchantment_level_for — both/listen
- hook:get_equip_sound — server/listen [item]
- hook:get_equipment_drop_chance — server/listen
- hook:grindstone_place — server/cancel
- hook:grindstone_take — server/cancel
- hook:gui_layer_draw — client/listen
- hook:gui_layer_post — client/listen
- hook:gui_layer_pre — client/cancel
- hook:gui_render_post — client/listen
- hook:hand_drawn — client/listen
- hook:hanging_break — server/cancel
- hook:hanging_place — server/cancel
- hook:has_analog_output — server/collect [block]
- hook:health_hud — client/replace
- hook:hears_projectile_impacts — server/collect
- hook:highlight_tip — client/listen [item]
- hook:hopper_inventory_search — server/listen
- hook:hopper_pickup_item — server/cancel
- hook:hotbar_attack_indicator_progress — client/listen
- hook:hurt_enemy — server/listen [item]
- hook:ignited_by_lava — server/replace [block]
- hook:ingredient — both/collect
- hook:ingredient_test — both/listen
- hook:input_key — client/listen
- hook:instantiate_block_state_definition — client/collect
- hook:interaction_key_mapping_triggered — client/cancel
- hook:inventory_block_start — server/cancel
- hook:inventory_move_item — server/cancel
- hook:inventory_tick — server/listen [item]
- hook:is_bonemeal_success — server/collect [block]
- hook:is_combine_repairable — both/listen [item]
- hook:is_fertile — server/collect [block]
- hook:is_fire_source — server/replace [block]
- hook:is_ladder — both/listen [block]
- hook:is_not_replaceable_by_pick_action — server/listen [item]
- hook:is_pathfindable — server/collect [block]
- hook:is_piglin_currency — both/listen [item]
- hook:is_primary_item_for — server/listen [item]
- hook:is_signal_source — server/listen [block]
- hook:is_slime_block — server/collect [block]
- hook:is_sticky_block — server/collect [block]
- hook:is_valid_bonemeal_target — both/replace [block]
- hook:item_after_vertical_collision — both/cancel [block]
- hook:item_attribute_modifier — both/listen
- hook:item_bar — client/listen [item]
- hook:item_consumption_teleport — server/cancel
- hook:item_crafted — server/listen
- hook:item_decorations — client/listen [item]
- hook:item_despawn — server/listen
- hook:item_expire — server/listen
- hook:item_fished — server/collect
- hook:item_interact_mob — both/replace [item]
- hook:item_model_property — client/listen
- hook:item_model_range_property — client/listen
- hook:item_model_select_property — client/listen
- hook:item_model_update — client/listen
- hook:item_picked_up — server/listen
- hook:item_picked_up_partial — server/listen
- hook:item_picked_up_post — server/listen
- hook:item_smelted — server/listen
- hook:item_spawn — server/listen
- hook:item_stacked_on_other — both/cancel
- hook:item_tint_source — client/listen
- hook:item_tooltip — client/listen
- hook:item_toss — server/cancel
- hook:items — both/collect
- hook:key_mapping_pre — client/cancel
- hook:leaves_decay — server/cancel
- hook:left_click_block — server/cancel
- hook:left_click_empty — client/listen
- hook:level_load — server/listen
- hook:level_save — server/listen
- hook:level_tick_post — both/listen
- hook:level_tick_pre — both/listen
- hook:level_unload — server/listen
- hook:levels_reset — server/listen
- hook:light_emission — both/replace [block]
- hook:lightning_strike — server/cancel
- hook:living_breathe — server/listen
- hook:living_change_target — server/cancel
- hook:living_conversion_post — server/listen
- hook:living_conversion_pre — server/cancel
- hook:living_damage_post — server/listen
- hook:living_damage_pre — server/listen
- hook:living_death — server/cancel
- hook:living_death_message — server/collect
- hook:living_death_post — server/listen
- hook:living_destroy_block — server/cancel
- hook:living_drops — server/cancel
- hook:living_drown — server/cancel
- hook:living_entity_use_item_finish — both/listen
- hook:living_entity_use_item_start — both/cancel
- hook:living_entity_use_item_stop — both/cancel
- hook:living_entity_use_item_tick — both/cancel
- hook:living_equipment_change — server/listen
- hook:living_equipment_listened — server/collect
- hook:living_experience_drop — server/cancel
- hook:living_fall — both/cancel
- hook:living_flying_speed — both/listen
- hook:living_get_projectile — both/collect
- hook:living_heal — both/cancel
- hook:living_incoming_damage — server/cancel
- hook:living_jump — both/listen
- hook:living_jump_power — both/listen
- hook:living_knockback — server/cancel
- hook:living_shield_block — server/listen
- hook:living_speed — both/listen
- hook:living_use_totem — server/cancel
- hook:living_visibility — server/listen
- hook:loot_condition — server/collect
- hook:loot_drops — server/collect
- hook:loot_function — server/collect
- hook:loot_table_load — server/collect
- hook:makes_open_trapdoor_above_climbable — both/listen [block]
- hook:makes_piglins_neutral — server/listen [item]
- hook:map_decoration_types — both/collect
- hook:map_decorations — client/collect
- hook:may_place_on — server/replace [block]
- hook:may_place_on_v2 — server/replace [block]
- hook:menu_background — client/listen
- hook:menu_button — server/listen [block_entity]
- hook:menu_clicked — server/listen
- hook:menu_closed — server/listen
- hook:menu_extra_data — server/replace
- hook:menu_links — server/collect
- hook:menu_quick_move — server/cancel [block_entity]
- hook:menu_slot_rules — both/listen [menu]
- hook:menu_still_valid — server/listen [menu]
- hook:menu_transfer — server/replace [menu]
- hook:minecart_pass — server/listen [block]
- hook:minimap — client/replace
- hook:mob_despawn — server/listen
- hook:mob_effect_added — server/listen
- hook:mob_effect_applicable — server/replace
- hook:mob_effect_expired — server/cancel
- hook:mob_effect_remove — server/cancel
- hook:mob_killed — server/listen
- hook:mob_spawn_placement_check — server/listen
- hook:mob_spawn_position_check — server/listen
- hook:mob_spawned — server/listen
- hook:mob_split — server/cancel
- hook:mod_container_viewers — server/listen
- hook:mod_mismatch — both/collect
- hook:mod_slot_changed — server/listen
- hook:mod_slot_will_change — server/cancel
- hook:model_baking_completed — client/listen
- hook:modify_custom_spawners — server/listen
- hook:modify_default_components — both/collect
- hook:moisture_change — server/cancel
- hook:mouse_button_post — client/listen
- hook:mouse_button_pre — client/cancel
- hook:mouse_scrolling — client/cancel
- hook:movement_input — client/listen
- hook:music — client/listen
- hook:music_layers — client/collect
- hook:neighbor_changed — server/listen [block]
- hook:neighbor_notify — server/cancel
- hook:note_block_change — server/cancel
- hook:note_block_play — server/cancel
- hook:on_block_exploded — server/listen [block]
- hook:on_block_placed_by — server/listen [item]
- hook:on_block_state_change — both/listen [block]
- hook:on_caught_fire — server/listen [block]
- hook:on_chunk_unloaded — both/listen [block_entity]
- hook:on_destroyed_by_player — server/replace [block]
- hook:on_destroyed_by_push_reaction — server/listen [block]
- hook:on_dropped_by_player — server/cancel [item]
- hook:on_effect_added — server/listen
- hook:on_entity_item_update — server/cancel [item]
- hook:on_entity_swing — both/cancel [item]
- hook:on_equip — server/listen
- hook:on_item_use_first — server/replace [item]
- hook:on_left_click_entity — server/cancel [item]
- hook:on_neighbor_change — server/listen [block]
- hook:on_tree_grow — server/replace [block]
- hook:on_use_tick — both/listen [item]
- hook:panel_event — client/listen
- hook:perform_bonemeal — server/listen [block]
- hook:permissions_changed — server/cancel
- hook:pickup_xp — server/cancel
- hook:piston_carries_block_entity — both/replace [block]
- hook:piston_post — server/listen
- hook:piston_pre — server/cancel
- hook:piston_push_reaction — both/replace [block]
- hook:play_hit_sound — client/cancel [block]
- hook:play_level_sound_at_entity — both/cancel
- hook:play_level_sound_at_position — both/cancel
- hook:play_sound — client/listen
- hook:play_sound_source — client/listen
- hook:play_streaming_source — client/listen
- hook:player_advancement_done — server/listen
- hook:player_advancement_progress — server/listen
- hook:player_arm_swing — server/listen
- hook:player_attack_cooldown_reset — server/listen
- hook:player_bed_enter — server/cancel
- hook:player_bed_leave — server/listen
- hook:player_break_speed — both/cancel
- hook:player_brewed_potion — server/listen
- hook:player_bucket_entity — server/listen
- hook:player_bundle_item_select — server/listen
- hook:player_change_beacon_effect — server/listen
- hook:player_changed_dimension — server/listen
- hook:player_client_loaded_world — server/listen
- hook:player_clone — server/listen
- hook:player_command — server/cancel
- hook:player_commands_sent — server/collect
- hook:player_container_close — server/listen
- hook:player_container_open — server/listen
- hook:player_deep_sleep — server/listen
- hook:player_destroy_item — server/listen
- hook:player_destroyed_block — server/listen
- hook:player_died — server/listen
- hook:player_edit_book — server/cancel
- hook:player_egg_throw — server/listen
- hook:player_elytra_boost — server/listen
- hook:player_enchant_item — server/listen
- hook:player_exp_cooldown_change — server/listen
- hook:player_fish — server/cancel
- hook:player_flower_pot_manipulate — server/listen
- hook:player_flyable_fall — server/listen
- hook:player_game_mode_changed — server/cancel
- hook:player_handshake — server/cancel
- hook:player_harvest_check — both/collect
- hook:player_heart_type — client/listen
- hook:player_input — server/listen
- hook:player_insert_lectern_book — server/listen
- hook:player_inventory_changed — server/listen
- hook:player_item_cooldown — server/cancel
- hook:player_item_frame_change — server/listen
- hook:player_item_mend — server/listen
- hook:player_item_smithed — server/listen
- hook:player_jump — server/listen
- hook:player_kicked — server/listen
- hook:player_launch_projectile — server/listen
- hook:player_leaving — server/listen
- hook:player_lectern_page_change — server/listen
- hook:player_level_change — server/listen
- hook:player_load_from_file — server/listen
- hook:player_logged_in — server/listen
- hook:player_logged_out — server/listen
- hook:player_login — server/cancel
- hook:player_login_profile — server/listen
- hook:player_loom_pattern_select — server/listen
- hook:player_map_filled — server/listen
- hook:player_move — server/cancel
- hook:player_move_packet — server/listen
- hook:player_name_entity — server/listen
- hook:player_name_format — both/collect
- hook:player_open_sign — server/listen
- hook:player_passage_cross — server/cancel
- hook:player_pick_item — server/cancel
- hook:player_pickup_arrow — server/listen
- hook:player_pong — server/listen
- hook:player_ready_arrow — server/listen
- hook:player_recipe_book_click — server/listen
- hook:player_recipe_book_settings_change — server/listen
- hook:player_recipe_discovered — server/cancel
- hook:player_respawn_position — server/listen
- hook:player_respawned — server/listen
- hook:player_riptide — server/listen
- hook:player_save_to_file — server/listen
- hook:player_set_spawn — server/cancel
- hook:player_shear_entity — server/cancel
- hook:player_shield_disable — server/listen
- hook:player_spawn_phantoms — server/replace
- hook:player_sprint — server/listen
- hook:player_start_spectating_entity — server/listen
- hook:player_start_tracking — server/listen
- hook:player_stat_award — server/cancel
- hook:player_stays_on_ground_surface — both/listen
- hook:player_stonecutter_recipe_select — server/listen
- hook:player_stop_spectating_entity — server/listen
- hook:player_stop_tracking — server/listen
- hook:player_stop_using_item — server/listen
- hook:player_swap_hands — server/cancel
- hook:player_swap_with_equipment_slot — server/listen
- hook:player_switch_hotbar_slot_post — server/listen
- hook:player_switch_hotbar_slot_pre — server/cancel
- hook:player_tab_list_name_format — server/collect
- hook:player_take_lectern_book — server/listen
- hook:player_teleport_end_gateway — server/cancel
- hook:player_teleported — server/listen
- hook:player_tick_post — both/listen
- hook:player_tick_pre — both/listen
- hook:player_toggle_entity_age_lock — server/listen
- hook:player_toggle_flight — server/cancel
- hook:player_toggle_sneak — server/listen
- hook:player_totem — server/listen
- hook:player_trade — server/listen
- hook:player_unleash_entity — server/listen
- hook:player_velocity — server/listen
- hook:player_xp_change — server/cancel
- hook:player_xp_level_change — server/cancel
- hook:portal_create — server/listen
- hook:portal_spawn — server/cancel
- hook:potential_spawns — server/cancel
- hook:potion_brew_post — server/listen
- hook:potion_brew_pre — server/cancel
- hook:potion_splash — server/listen
- hook:pre_remove_side_effects — server/collect [block_entity]
- hook:prepare_hopper_transfer — server/listen
- hook:prepare_item_craft — server/replace
- hook:prepare_item_enchant — server/listen
- hook:prepare_smithing — server/replace
- hook:projectile_impact — server/cancel
- hook:projectile_launch — server/listen
- hook:raid_spawn_wave — server/listen
- hook:raid_state_change — server/listen
- hook:rail_can_make_slopes — server/collect [block]
- hook:rail_direction — both/collect [block]
- hook:rail_flexible — server/collect [block]
- hook:rail_valid_shape — server/collect [block]
- hook:random_tick — server/cancel [block]
- hook:recipe_book_categories — both/listen
- hook:recipe_property_sets — both/collect
- hook:recipe_sources — server/collect
- hook:recipes_received — client/listen
- hook:register_block_state_models — client/collect
- hook:register_block_tint_sources — client/listen
- hook:register_cauldron_fluid_content — server/collect
- hook:register_cauldron_interaction — both/listen
- hook:register_client_commands — client/collect
- hook:register_color_resolvers — client/listen
- hook:register_commands — server/collect
- hook:register_configs — both/collect
- hook:register_debug_entries — client/collect
- hook:register_debug_renderers — client/collect
- hook:register_dimension_transition_screen — client/collect
- hook:register_enchantment_damage_effects — server/collect
- hook:register_entity_layers — client/listen
- hook:register_entity_renderers — client/listen
- hook:register_entity_spectator_shaders — client/collect
- hook:register_fluid_models — client/collect
- hook:register_game_tests — server/listen
- hook:register_gui_layers — client/collect
- hook:register_item_models — client/collect
- hook:register_item_tint_sources — client/collect
- hook:register_json_animation_types — client/collect
- hook:register_layer_definitions — client/collect
- hook:register_load_conditions — server/collect
- hook:register_model_loaders — client/collect
- hook:register_particle_groups — client/collect
- hook:register_particle_providers — client/listen
- hook:register_preset_editors — client/collect
- hook:register_range_select_item_model_property — client/collect
- hook:register_render_pipelines — client/collect
- hook:register_runtime_sprites — client/collect
- hook:register_select_item_model_property — client/collect
- hook:register_special_model_renderer — client/listen
- hook:register_sprite_sources — client/collect
- hook:register_texture_atlases — client/collect
- hook:register_villager_professions — server/collect
- hook:registered_player_command — server/cancel
- hook:release_using — both/listen [item]
- hook:remove_block — server/replace [block]
- hook:render_arm — client/cancel
- hook:render_fog — client/listen
- hook:render_frame_post — client/listen
- hook:render_frame_pre — client/listen
- hook:render_gui_post — client/listen
- hook:render_gui_pre — client/cancel
- hook:render_hand — client/cancel
- hook:render_item_in_frame — client/cancel
- hook:render_level_stage — client/listen
- hook:render_living_post — client/listen
- hook:render_living_pre — client/cancel
- hook:render_name_tag — client/listen
- hook:render_needs — client/collect
- hook:render_player_post — client/listen
- hook:render_player_pre — client/cancel
- hook:render_tooltip_gather_components — client/cancel
- hook:render_tooltip_pre — client/cancel
- hook:render_tooltip_texture — client/listen
- hook:replay_advanced — client/listen
- hook:replay_closed — client/listen
- hook:replay_open_failed — client/listen
- hook:replay_opened — client/listen
- hook:resource_pack_status — server/listen
- hook:respawn_position — server/collect [block]
- hook:right_click_block — both/cancel
- hook:right_click_empty — client/listen
- hook:right_click_item — both/cancel
- hook:rotate — server/collect [block]
- hook:run_mod_command — server/cancel
- hook:scheduled_task — server/listen
- hook:screen — both/replace [block_entity]
- hook:screen_char_typed_post — client/cancel
- hook:screen_char_typed_pre — client/cancel
- hook:screen_click — client/replace [block_entity]
- hook:screen_closing — client/listen
- hook:screen_draw — client/listen [block_entity]
- hook:screen_exclusion_areas — client/collect
- hook:screen_init_post — client/listen
- hook:screen_key_pressed_post — client/cancel
- hook:screen_key_pressed_pre — client/cancel
- hook:screen_key_released_post — client/cancel
- hook:screen_key_released_pre — client/cancel
- hook:screen_mouse_button_pressed_post — client/listen
- hook:screen_mouse_button_pressed_pre — client/cancel
- hook:screen_mouse_button_released_post — client/listen
- hook:screen_mouse_button_released_pre — client/cancel
- hook:screen_mouse_dragged_post — client/listen
- hook:screen_mouse_dragged_pre — client/cancel
- hook:screen_mouse_scrolled_post — client/listen
- hook:screen_mouse_scrolled_pre — client/cancel
- hook:screen_opening — client/replace
- hook:screen_preedit_post — client/listen
- hook:screen_preedit_pre — client/cancel
- hook:screen_render_background — client/listen
- hook:screen_render_foreground — client/listen
- hook:screen_render_inventory_mob_effects — client/cancel
- hook:screen_render_post — client/listen
- hook:screen_render_pre — client/cancel
- hook:screen_room — client/collect
- hook:screen_tooltip — client/collect [block_entity]
- hook:screen_transparent_background — client/cancel
- hook:screenshot — client/cancel
- hook:sculk_bloom — server/listen
- hook:server_about_to_start — server/listen
- hook:server_chat — server/cancel
- hook:server_list_ping — server/cancel
- hook:server_started — server/listen
- hook:server_starting — server/listen
- hook:server_stopped — server/listen
- hook:server_stopping — server/listen
- hook:server_tick — server/listen
- hook:server_tick_rate_changed — server/listen
- hook:setting_changed — client/listen
- hook:shader_params — client/listen
- hook:should_apply_effect_tick_this_tick — server/listen
- hook:should_cause_block_break_reset — client/listen [item]
- hook:should_cause_reequip_animation — client/listen [item]
- hook:should_check_weak_power — server/collect [block]
- hook:should_display_fluid_overlay — client/collect [block]
- hook:should_hide_adjacent_fluid_face — client/collect [block]
- hook:should_redstone_wire_connect_to — server/collect [block]
- hook:sign_changed — server/cancel
- hook:sleep_finished_time — server/cancel
- hook:smoke_source — server/replace [block]
- hook:sound_engine_load — client/listen
- hook:sound_type — both/listen [block]
- hook:spawn_change — server/listen
- hook:sponge_absorb — server/listen
- hook:spread_players_teleport — server/cancel
- hook:sprite_source — client/collect
- hook:standalone_models — client/collect
- hook:state_at_viewpoint — client/collect [block]
- hook:state_for_placement — server/replace [block]
- hook:stateful_block_entity — both/listen [block_entity]
- hook:station_closing — server/collect
- hook:submit_custom_geometry — client/listen
- hook:sweep_attack — both/cancel
- hook:tab_complete — server/collect
- hook:tags_updated — both/listen
- hook:target_hit — server/listen
- hook:teleport_command — server/cancel
- hook:texture_atlas_stitched — client/listen
- hook:thunder_change — server/cancel
- hook:tick_block — server/cancel [block]
- hook:tick_target_millis — client/listen
- hook:time_skip — server/cancel
- hook:tnt_primed — server/cancel
- hook:toast_add — client/cancel
- hook:tool_modified_state — both/cancel [block]
- hook:tooltip — client/collect [item]
- hook:tooltip_component — client/replace [item]
- hook:tooltip_component_draw — client/listen [item]
- hook:trade_select — server/listen
- hook:trade_with_villager — server/collect
- hook:update_shape — server/replace [block]
- hook:use_animation — client/listen [item]
- hook:use_duration — both/listen [item]
- hook:use_item — both/replace [item]
- hook:use_item_on — server/replace [block]
- hook:use_item_on_block — both/cancel
- hook:use_on — both/replace [item]
- hook:use_without_item — server/replace [block]
- hook:validate_tickets — server/listen
- hook:vanilla_game_event — server/cancel
- hook:vault_change_state — server/listen
- hook:vault_loot — server/listen
- hook:vehicle_create — server/listen
- hook:vehicle_damage — server/cancel
- hook:vehicle_destroy — server/listen
- hook:vehicle_moved — server/listen
- hook:viewed_level_sound — client/listen
- hook:village_siege — server/cancel
- hook:visuals — client/listen
- hook:weak_changes — server/collect [block]
- hook:weather_change — server/cancel
- hook:whitelist_state_update — server/listen
- hook:wind_burst — server/collect
- hook:window_resize — client/listen
- hook:world_border_bounds_change_finish — server/listen
- hook:world_border_bounds_changed — server/listen
- hook:world_border_center_changed — server/listen
- hook:world_drawn — client/listen
- hook:world_lifecycle — server/listen
- hook:world_saved — server/listen
- hook:world_view_drawn — client/listen
- hook:world_views — client/collect
- hook:xp_orb_targeting — server/listen
- hook:xp_repair_ratio — server/listen [item]
- hook:zoom — client/replace
