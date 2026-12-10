# Test procedure

Everything here is checked in game: a datapack has no unit tests. Run these in order; each block says what you should see.

**What was and wasn't verified before this PR:** the new functions were linted statically (every `function` call resolves, macro lines start with `$`, every objective is declared in `load`), but **nothing was run in a Minecraft server**. Treat the sections marked ⚠ as the likeliest to need a tweak (command syntax or entity data that differs between versions).

## 0. Setup

1. Put `coin-datapack` and `muerte-datapack` (this branch) in the world's `datapacks/`. Resource pack optional.
2. `/reload`. Expected: no red error in the server log. `/datapack list` shows both enabled.
3. `/scoreboard objectives list` includes: `muerte.fog`, `muerte.coli`, `muerte.cell`, `muerte.lease`, `muerte.gen`, `muerte.a_mortnee`, `muerte.a_join`, `muerte.a_win`, `muerte.a_trap`, `muerte.a_potion`, `muerte.a_house`, `muerte.a_naked`, `muerte.ach_coins`, `pact`, `claim`.
4. Make yourself an admin for chat buttons: `/tag <you> add muerte.admin`. Make yourself op.
5. You need at least 2 players for most tests, and **4** for the Colisée. Solo shortcuts exist (they are called out below). Handy cheats:
   - Enrol yourself: `/function muerte:join/player {color:"FF8800"}`
   - Skip the clock: `/scoreboard players set $time muerte.time 12100` (10 min left is 12000), `... 100` (almost over), `... 68500` (inside the first 3 minutes).
   - Pretend there are 4 participants: `/scoreboard players set $count muerte.participants 4` after the start.
   - Reset everything: `/function muerte:cleanup`.
6. Build once, in the overworld, outside the island square: an **arena** (2 chests of gear, 2 spawn spots, a nether portal back to the island), a **Hub** area with 2 **cells** (a room with a chest of gear), and a **shop counter**.

## 1. Regression (nothing from the old flow broke)

1. Enrol two players, `/function muerte:start`. Expected: title, 5 s countdown, boss bar, "C'est parti !".
2. Player A kills player B. Expected: "+1 kill", thunder for everyone, B becomes spectator following A, sneak cycles the target.
3. `/trigger invisible` toggles being followable. `/trigger reclaim` works as before.
4. B dies by lava / fall (a 2nd death on a fresh match): the "Reclamer le point" button shows; clicking it gives A a kill; letting 5 min pass loses it.
5. With one player left, run `execute as <winner> run function muerte:end`. Expected: winner title, everyone teleported to them and back to survival, kill recap, netherite coins for the winner and kills, state cleaned.
6. PR #18 content still works: `/function muerte:endpoint/set`, last survivor gets the teleport button, enderman particles, totem effect on revived spectators at the end.

## 2. Brume (island border)

Setup: stand at the island centre. `/function muerte:border/set {radius:60}`. Expected: green message with the centre and half-side. A bad value (`{radius:3}`) is refused.

1. Start a match (1 participant is enough). Walk toward the edge. At 10 blocks before the edge (50 blocks from the centre on one axis): action bar "La Muerte te guette…", soul particles, a soft whisper.
2. Cross the edge. Expected: title "La Muerte t'appelle", Darkness and Slowness, heartbeat sound, then Nausea at 2 s and Wither at 5 s, and the action bar shows the seconds left (15 → 0).
3. Stay out for the full 15 s. Expected: soul-fire burst, wither death sound, you die. Everyone sees "est mort (brume)" and a **claimable** reclaim button (second player clicks it: a kill is credited).
4. Walk back inside before 15 s. Expected: effects stop and the gauge drains (a second excursion restarts with fewer than 15 s only if you didn't wait; wait 5 s inside and it should be fresh).
5. Square check: leave on the diagonal and on both axes (+X, -X, +Z, -Z). All four sides trigger at the same distance.
6. Exemptions (each must **not** trigger the Brume): a spectator flying outside, a player not enrolled, a player in the Nether, a duelist in the Colisée (section 5), a Vending spirit (section 6).
7. Edge cases: ender pearl or elytra across the edge (still triggers on landing outside); riding a boat/horse out; starting a match while standing outside (15 s to come back, no teleport); `/function muerte:border/clear` removes the limit; `/reload` mid-match keeps the config.

## 3. Lieu de la Fin

Setup: stand at two different spots and run `/function muerte:endplace/add` at each. `/function muerte:endplace/list` shows 2. `/function muerte:endplace/remove {index:1}` then re-add. Expected: counts update.

1. Start a match with 2 players. The place is picked silently (nothing in chat).
2. `/scoreboard players set $time muerte.time 12001`. At 12000 expected: title "Le Lieu de la Fin", coordinates in chat, a light column (end rod particles) and a witch-particle circle at the spot, visible from far away, soft beacon hum nearby.
3. Run `/scoreboard players set $time muerte.time 100` and wait. At 0: title "Temps ecoule !", dragon growl, the place is open.
4. Both players run to the spot. The first player within 4 blocks (and alive) wins: the winner title/rewards play as for `muerte:end`, everybody teleported to the winner, state cleaned up, the marker and particles removed.
5. Edge cases:
   - Nobody registered: at 0, chat says the match continues until the last survivor.
   - Only one place registered: always that one. Re-test two matches in a row with 2 places and see both come up eventually.
   - Both players enter on the same tick: the nearest one to the centre wins (fine, no crash).
   - A dead player or a Vending spirit standing in the zone does **not** win.
   - Last survivor alive before the timer ends: the old behaviour (the end command / the #18 teleport offer) still applies and the place is not needed.
   - Match cleaned mid-way (`/function muerte:cleanup`): the marker and particles disappear and the next match starts fresh.
   - ⚠ The marker lives in a chunk; if no player is within render distance of it, nothing ticks. Confirm the win triggers when you arrive after a long walk.

## 4. Succes (achievements)

Rule reminder: once per player per world; in a match the coins are paid after the match, outside a match within 5 s. Coins are netherite coins with the player's own portrait.

For every test, check the chat line "[Succes] <name> — +N piece(s) netherite", the toast sound, the totem particles, and afterwards the item in your inventory. Use `/scoreboard players reset <you> muerte.a_<id>` to retry.

| Id | Name | Coins | How to trigger |
|---|---|---|---|
| `mortnee` | Mort-née | 1 | Die in the first 3 min: set `$time` to 68500 and die. |
| `join` | Bienvenue sur l'île | 1 | Start any match you are enrolled in. |
| `win` | Survivant | 3 | Win a match. |
| `naked` | À poil | 4 | Win without ever wearing armor (put on a helmet for 1 s → no award). |
| `trap` | Piégeur | 2 | Take (via the reclaim button) a trap death: a death by something not fall/lava/fire/drowning, e.g. suffocation or a dispenser. |
| `potion` | Alchimiste | 2 | Throw a splash/lingering potion of harming and kill a player within 10 s. ⚠ heuristic: a melee kill within 10 s of throwing any potion also counts. |
| `house` | Architecte | 2 | `/trigger claim`. |

1. For each automatic one, check it is paid **after** the match ends (chat shows "+N piece(s) netherite versee(s)" and coins appear).
2. Get the same achievement twice. Expected: no second award, no duplicate coins.
3. `Architecte`: with no admin online (`/tag <you> remove muerte.admin`): "Aucun admin en ligne". With the tag: the player runs `/trigger claim`; the admin gets "[Valider] [Refuser]". Clicking Valider as op gives the achievement. Refuser sends a refusal to the player. Claim twice quickly: "demande deja en attente". A non-op clicking the button must be refused by the server.
4. Dying players are paid too, and a player who left the match before the end is paid when they return.
5. Disconnect with pending coins and reconnect later: coins arrive within 5 s.
6. Edge cases: the portrait read fails (rare) → message "Impossible de lire ton pseudo", coins kept for the next attempt; achievements earned outside any match arrive within 5 s.

## 5. Colisée

Setup: stand at the two arena spawn spots and run `/function muerte:coliseum/set_a` and `/function muerte:coliseum/set_b`; `/function muerte:coliseum/enable`. Fill the arena chests with farmed gear.

1. With fewer than 4 participants nothing happens on death (the feature stays out of the way). Check this with 2-3 players first.
2. With 4 participants (use the `$count` cheat if you have fewer): the first death gets "Tu es le premier duelliste", still a spectator. The second death teleports both to the arena.
3. Both: adventure mode, full health, Resistance for 30 s, title "Colisée", boss countdown in the action bar. They can open the chests and equip. Hitting each other during the first 30 s does no damage.
4. After 30 s: "COMBAT !", dragon growl, PvP on.
5. Winner: totem effect, adventure → survival, "gagne le duel et revient dans la partie", tagged alive again (`/tag <winner> list`), counted in the alive total. They walk back through the nether portal. Their kill counts in the recap.
6. Loser: becomes a normal spectator following a living player.
7. Edge cases:
   - Timeout: let 3 min pass → both stay dead, spectators.
   - Both die on the same tick (TNT): "Les deux duellistes sont tombes".
   - One disconnects during the loot or fight phase → the other wins.
   - The loser disconnects, the winner wins, the loser comes back later → becomes a spectator, not stuck in adventure.
   - The match ends during the duel (a third player wins, `muerte:end` or the end place): both duelists are brought to the winner and each get 1 netherite coin.
   - A death by Brume/other counts as one of the first two deaths.
   - Arena points missing: the feature refuses to start and tells you which point is missing.
   - After the duel no second duel in the same match.
   - `/function muerte:coliseum/disable` → deaths work as before.
   - Duelists drops: items at the death spot are normal drops and can despawn.

## 6. Pacte, Cellules, Boutique, Esprit

Setup:
1. Stand in each cell's arrival spot: `/function muerte:cell/set {id:1}` and `{id:2}`. Each cell chest is stocked with farmed gear. `/function muerte:cell/list` shows state 1 ("à remplir") for both.
2. Hold a farmed **wither skeleton skull** in the main hand and run `/function muerte:cell/seal {id:1}`. Expected: the skull is consumed, state 2 (prête). Without a skull: refused. On a cell already ready: refused.
3. Place a chest or any prop, stand where the counter should be, run `/function muerte:shop/create`. A floating label appears.
4. Optional: `/scoreboard players set #price muerte.cell 3` (default 3), `/data modify storage muerte:config pact_model set value "muerte:pact"` once the resource pack model exists.

Buying:
1. Right-click the counter with fewer than 3 netherite coins: "Il faut 3 piece(s) netherite", villager "no". With 3 coins: coins are consumed and a **Pacte de l'Esprit** (totem look, enchant glint, lore "Cellule 1") is given. `/function muerte:cell/list` shows cell 1 in state 3 with a lease of 4.
2. Buy again with a Pacte in the inventory or in the offhand: refused. With no cell ready: "Rupture de stock".

Using the Pacte (match with 2+ players, you enrolled):
1. **Hold the Pacte in either hand** and get killed by another player. Expected: you die normally (thunder, kill credited), the Pacte drops on the ground (it must not vanish), and chat shows "[Revenir en Esprit] [Rester spectateur]".
2. Click "Revenir en Esprit" (within 30 s). Expected: the dropped Pacte disappears; you appear in cell 1 in adventure mode with a wither skull on your head; everybody else gets the Darkness effect, a wither sound, and the message "Un esprit est revenu d'entre les morts…". The cell is now state 1 (à remplir).
3. In adventure mode check you can open the cell chest, take the gear, and cannot break blocks. Walk to the island through the portal; the Brume does not affect you. Spectators following living players can follow you too.
4. Kill your killer. Expected: totem effect, "Vengeance !", survival mode, the skull is removed from your head. A kill is counted.
5. Variations:
   - Without the Pacte in hand (in the inventory only): the death is a normal one, no offer.
   - Pacte in the offhand: works.
   - Click "Rester spectateur" or wait 30 s: no revival; the Pacte stays on the ground and the cell stays sold. Another player picking it up and dying with it in hand can use it.
   - Your killer died before you chose: you come back in survival (no skull), and the title says "Ton tueur n'est plus…".
   - Indirect death (fall): same free return in survival.
   - The spirit dies again: skull destroyed (no drop), becomes a normal spectator.
   - The Pacte item is destroyed (lava) before you choose: "Le Pacte a disparu".
   - Two Pacts held by two dying players on the same tick: both offers work with their own cells.
   - Last normal player + a spirit alive: the normal player is considered the last survivor and `muerte:end` accepts them; the spirit does not block the end, and the spirit cannot win at the end place.
   - The match ends with a spirit alive: skull removed, back to survival.
   - Lease: finish 4 matches without using a bought Pacte. After the 4th, cell 1 is state 2 again and the old Pacte no longer works (die holding it: no offer).
   - Buy two Pacts for two cells, ready cells are used in id order.
   - A Pacte bought while a match is running works in that match.

## 7. Cross-feature edge cases

1. A Pacte holder is one of the first two deaths with the Colisée on: they go to the arena, no Pacte offer is made and the item stays on the ground.
2. A spirit walks outside the Brume square then kills their target outside it: back to normal player, the Brume applies from then (15 s).
3. A Colisée winner (or a spirit who became normal) starts outside the square: they are exempt from the Brume until their first entry into the island, then subject to it like everyone. Verify they are not killed in the Hub and that leaving the island again afterwards does trigger it.
4. Winning at the end place while a duel is running: both duelists get their 1 coin and the achievement payout also arrives.
5. Two achievements in one match (e.g. Bienvenue + Survivant): coins are summed in a single `coins:give` call.
6. `/reload` mid-match: nothing resets (scoreboards, cell states, config storages persist; markers stay).
7. Reconnect: a player who disconnected inside the Colisée/while holding offers returns without being stuck in adventure or with a ghost tag (a `/function muerte:cleanup` strips everything).

## 8. Cleanup

1. `/function muerte:cleanup` during each of the scenarios above. Expected: no spirit stays in adventure, no skull on heads, no marker entities (`/execute if entity @e[type=marker,tag=muerte.endmark]` is empty), the boss bar is gone, `$phase muerte.coli` is 0. Configs remain: border (`$r muerte.fog`), end places, colisée points, cells, shop counters, achievements and pending coins.

## 9. Commandes admin, aide bilingue et prime de série

**Not run in a Minecraft server** (static lint only: every `function` resolves, objectives are declared, tellraw JSON parses). Sections marked ⚠ are the likeliest to need a tweak.

Setup: 2 players (A, B) enrolled with `/function muerte:join/player {color:"FF8800"}`; A is op.

### 9.1 Admin commands

1. `/function muerte:admin/help`: French list (default). Click `[English]` → English list. Both mention start/test/pause/resume/reset/status/wins.
2. `/function muerte:admin/status` before anything: "Partie : arretee".
3. `/function muerte:admin/start`: same as `muerte:start` (countdown, bossbar). `admin/start` during a match is refused ("deja lancee").
4. **Pause during the countdown**: `/function muerte:admin/pause` in the first 5 s. Expected: "Partie en pause", action bar PAUSE, countdown frozen. `admin/resume`: the countdown continues where it stopped.
5. **Pause mid-match**: pause, check `/scoreboard players get $time muerte.time` twice 10 s apart: identical. Hit the other player: no damage (resistance + weakness), no kill counted. A second `admin/pause` is refused. `/function muerte:end` is refused while paused.
6. ⚠ `admin/resume`: timer runs again, resistance/weakness removed, no phantom kill/death processed. Brume, Lieu de la Fin reveal and reclaim windows stay frozen while paused and continue after.
7. `admin/status` while paused: "EN PAUSE".
8. `admin/reset` (running, paused, and after a test): everything is back to idle, no leftover effects/action bar, bossbar gone. Config, Succès, pending coins and win streaks are kept.

### 9.2 Test (dry-run) mode

1. Give A a streak: `/function muerte:admin/wins_set {player:"<A>",value:2}`.
2. `/function muerte:admin/test`. Expected: purple "[TEST]" bossbar title and a "Partie TEST" message; `admin/status` shows "Mode TEST".
3. A kills B, then `execute as <A> run function muerte:end`. Expected: normal win flow (title, tp, recap) **but**: no coins in anyone's inventory, `/function coins:winners` has no new entry, no achievement message (e.g. "Survivant" / "Bienvenue"), `muerte.ach_coins` stays 0, Pact leases unchanged, streak of A still 2. `$dry muerte.state` is back to unset/0 afterwards.
4. `admin/test` with nobody enrolled: refused, and `$dry` is not left on (`/scoreboard players get $dry muerte.state` → no score or 0).
5. A real match afterwards pays normally.

### 9.3 Bilingual help

1. `/trigger help` as player: French help (no `/function` needed, works outside a match too). The streak at the bottom reads 0.
2. Click `[English]` (= `/trigger help set 2`): English help. `/trigger help` again: still English (stored). Click `[Français]` (`set 3`): back to French.
3. Another player keeps their own language. Reconnect / `/reload`: language kept. `admin/reset` / `cleanup` do not reset it.
4. `/trigger help` can be used repeatedly (re-enabled every tick).

### 9.4 Win-streak bounty

Rule: after a win, the winner's streak is +1; every other participant of that match drops to 0; absentees keep theirs. Killing a player with streak `n` directly (which also resets their streak to 0 on the spot) pays the killer `2^min(n,cap)` coins instead of 1 (1→2, 2→4, 3→8 … cap `#cap muerte.wins`, default 6 → 64), paid at the end with the usual kill coins.

1. Match 1 (real, not test): A wins. Check `/scoreboard players get <A> muerte.wins` = 1, B = 0. A got the normal win coins.
2. Match 2: at the start, chat announces "[Prime] A (serie : 1) vaut 2 pieces ! / is worth 2 coins!". B kills A: bounty message in both languages, killer title unchanged ("+1 kill"). End the match with B as winner: B receives 2 (bounty) netherite coins for that kill + the winner coins. Count them in the inventory (portrait = B's name). A = 0, B = 1.
3. Streak 2 / 3: `admin/wins_set {player:"<A>",value:3}`, new match, B kills A: 8 coins for that kill. Value 10 with default cap: still 64.
4. `admin/wins_cap {value:2}`: value 3 now pays 4 coins. Restore with `{value:6}`.
5. Winner with streak ≥ 2 → chat "enchaine N victoires".
6. Edge cases:
   - Streaker dies of fall/lava/Brume and another player **reclaims** the point: **no bounty** (direct kills only; avoids farming via environment deaths).
   - **Bounty is consumed:** after B kills A (streak 2), `/scoreboard players get <A> muerte.wins` is 0 immediately. In the next match, killing A pays a normal 1 coin and no "[Prime]" announcement is made for A at the start. A's streak starts again at 1 only if A wins a match.
   - Streaker killed once, revived as Esprit and killed again in the same match: bounty paid once (`muerte.bountied`).
   - Streaker does not take part in the next match: keeps the streak. Takes part and loses: 0 at the end of that match.
   - Match cleaned with `admin/reset` mid-way: streaks unchanged (not awarded, not lost).
   - Test match: streaks never change.
   - Two kills on different streakers by the same player: both bonuses stack in the final payout.
   - ⚠ The killer's total coins at the end = kills + bonus (`end/reward_one`); verify with 1 normal kill + 1 bounty kill = 1 + 2 = 3 coins.
