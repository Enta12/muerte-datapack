# Test procedure

Everything here is checked in game: a datapack has no unit tests. Run these in order; each block says what you should see.

**What was and wasn't verified before these PRs (features + admin/help/bounty, now one branch):** the new functions were linted statically (every `function` call resolves, macro lines start with `$`, every objective is declared in `load`), but **nothing was run in a Minecraft server**. Treat the sections marked ⚠ as the likeliest to need a tweak (command syntax or entity data that differs between versions).

## 0. Setup

1. Put `coin-datapack` and `muerte-datapack` (this branch) in the world's `datapacks/`. Resource pack optional.
2. `/reload`. Expected: no red error in the server log. `/datapack list` shows both enabled.
3. `/scoreboard objectives list` includes: `muerte.fog`, `muerte.coli`, `muerte.cell`, `muerte.lease`, `muerte.gen`, `muerte.ach_coins`, `muerte.odd`, `muerte.rec`, `muerte.wins`, `muerte.lang`, `muerte.bonus`, and the triggers `claim`, `help`, `invisible`, `reclaim`, `endtp`.
4. Make yourself an admin for chat buttons: `/function muerte:admin/me` (or `/tag <you> add muerte.admin`; `admin/not_me` removes it). Make yourself op.
5. You need at least 2 players for most tests, and **4** for the Colisée. Solo shortcuts exist (they are called out below). Handy cheats:
   - Enrol yourself: `/function muerte:join/player {color:"FF8800"}`
   - Skip the clock: `/scoreboard players set $time muerte.time 12100` (10 min left is 12000), `... 100` (almost over), `... 68500` (inside the first 3 minutes).
   - Pretend there are 4 participants: `/scoreboard players set $count muerte.participants 4` after the start.
   - Reset everything: `/function muerte:cleanup`.
6. Build once, in the overworld, outside the island square: an **arena** (2 chests of gear, 2 spawn spots, a nether portal back to the island), a **Hub** area with 2 **cells** (a room with a chest of gear), and a **shop counter**.

## 1. Regression (nothing from the old flow broke)

1. Enrol two players, `/function muerte:start`. Expected: title, 5 s countdown, boss bar, "C'est parti !".
2. Player A kills player B. Expected: "+1 kill", thunder for everyone, B becomes spectator following A, sneak cycles the target. The lock is re-applied every tick: B cannot leave A's view (holding Shift only switches to the next living player, free-cam must not be possible).
3. `/trigger invisible` toggles being followable. `/trigger reclaim` works as before.
4. B dies by lava / fall (a 2nd death on a fresh match): the "Reclamer le point" button shows; clicking it gives A a kill; letting 5 min pass loses it.
5. With one player left, run `execute as <winner> run function muerte:end`. Expected: winner title, everyone teleported to them and back to survival, kill recap, netherite coins for the winner and kills, state cleaned.
6. `/function muerte:endpoint/set`; the last survivor gets the teleport button. Clicking it (`/trigger endtp`) teleports the survivor with enderman particles, then ends the game: all spectators are brought to the end point and resurrected with the totem effect, netherite coins are paid and the match closes (no need for a command block).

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

### 3.1 Place names and waypoint
Setup: register places with `/function muerte:place/at_temple` etc. (names are set automatically: Le Temple / The Temple, Station rouge / Red Station…), or `/function muerte:endplace/add_named {name_fr:"Ruines du nord",name_en:"Northern ruins"}`. A plain `endplace/add` is named "Lieu mysterieux / Mystery place". `/function muerte:endplace/list` shows the French names then the raw data.
1. At T-10 min (`/scoreboard players set $time muerte.time 12001`): the short **title** reads "Lieu de la Fin" (subtitle points to the chat, so it fits on screen). The **chat** shows both names (no coordinates) and a mention of the locator-bar marker. At 0 the "Temps ecoule" title appears and the names are repeated in chat.
2. ⚠ **Waypoint (locator bar):** at the reveal a **bright red (`FF0000`) bowtie marker** should appear on every participant's locator bar, from anywhere on the map. Pure red `FF0000` is clearly brighter than the wool red (`B02E26`), but check it is not confused with a red participant. Vanilla draws far icons as a small square whatever the style (the distance sprites come from the resource pack), so only the color distinguishes it from afar; the bowtie appears when near. It relies on an invisible armor stand with the `waypoint_transmit_range` attribute and `waypoint modify … style set minecraft:bowtie`, which I could not test. Check that: it shows, it is distinguishable from the players' dots (try several participants with different colors), and it disappears at cleanup. If the style command is rejected in the log, the color alone still applies.
3. ⚠ The chunk of the place is force-loaded from the reveal on so the waypoint, particles and win detection work even if nobody is near. Check `/forceload query` during the match, that it is released at cleanup, and that other force-loaded chunks of the server are untouched.

## 4. Succès (native advancements)

The achievements are real advancements in the tab **Île de la Muerte** (`L` key): toast, chat announcement, secret ones hidden until unlocked. They are regenerated from `tools/gen_advancements.py` (`python3 tools/gen_advancements.py`).

Rules: once per player per world (advancements are permanent); coins are netherite coins with the player's own portrait, put on hold during a match and paid right after it, or within 5 s outside a match. In test mode (`muerte:admin/test`, section 9.2) no Succès is granted at all (`ach/try` returns early). To retry a test: `/advancement revoke <you> only muerte:<id>`; to see them all: `/advancement grant <you> everything` is **not** recommended (it pays everything).

⚠ First check at `/reload`: the log must contain no error about `data/muerte/advancement/*.json`. Likeliest issues: the icon item ids (e.g. `minecraft:iron_spear`, `minecraft:music_disc_creator_music_box`, `music_disc_precipice`) if your version doesn't have them; only that advancement fails to load, the rest still works. Open the advancement screen and check there is a tab with the root and only 9 visible nodes (the 6 below plus the claimable Architecte, Avatar and Guilde, which are never secret) (Bienvenue, Survivant, Armurerie, Mélomane, Explorateur, Métro); every other Succès is secret (`hidden`) and appears only once earned.

For every test check: toast, chat announcement, `+N piece(s) netherite` line, and the coins in your inventory afterwards.

### 4.1 Base (auto)
| Id | Coins | How to trigger |
|---|---|---|
| `mortnee` Mort-née | 1 | Die in the first 3 min (`/scoreboard players set $time muerte.time 68500`). |
| `join` Bienvenue sur l'île | 1 | Be enrolled when a match starts. |
| `win` Survivant | 3 | Win a match. |
| `naked` À poil | 4 | Win without ever wearing armor (wearing a piece for 1 s cancels it). |
| `trap` Piégeur | 2 | Claim (reclaim button) a trap death (cause "piege"). |
| `potion` Alchimiste | 2 | Kill a player within 10 s of throwing a splash/lingering potion. ⚠ heuristic. |
| `firstblood` Premier sang | 1 | First direct kill of the match. |

### 4.2 Weapons (killer's main hand at the kill, ⚠ heuristic)
Mace 3 (`w_mace`), trident 2 (`w_trident`), bow 2 (`w_bow`), crossbow 2 (`w_crossbow`), **firework** 2 (`w_firework`: crossbow loaded with a rocket in the last 10 s), axe 2 (`w_axe`, any axe), sword 2 (`w_sword`), **bare hands** 3 (`w_fist`, empty main hand), **spear** 2 (`w_lance`, ⚠ needs a game version with spears; the function `ach/w_lance` is isolated for that reason).
Test: kill a player with each. Check that holding the weapon matters (switching to another item after the hit but before the kill gives the other weapon's achievement, a known limitation). Crossbow without a rocket gives `w_crossbow`, with a rocket `w_firework` only.

Via a reclaim (claim an indirect death):
- `w_wolf` Meute 2: the victim died with a wolf **you own** within 20 blocks. Tame a wolf, die next to it (fall), the claimer is the owner.
- `w_tnt` Dynamiteur 2: the victim died to a TNT explosion (cause "explosion"): light TNT next to a player. Claim it.
- `publicenemy` Ennemi public 2: claim 3 indirect deaths in one match.

### 4.3 Wins and feats (checked when the match ends, @winner)
| Id | Coins | Test |
|---|---|---|
| `w_netherite` Netherite | 4 | Win wearing **one** netherite armor piece. |
| `w_halfheart` 0,5 cœur | 4 | Win with exactly half a heart (`/damage` yourself to 1 HP before `muerte:end`, or `/attribute`). |
| `speedrun` Speedrun | 3 | Win with `$time` still ≥ 48000 (set it back up if you tested other things). |
| `pacifist` Pacifiste (secret) | 4 | Win with 0 kills. |
| `exterminator` Exterminateur (secret) | 4 | Win with at least 3 participants and all others killed by you. |
| `revenant` Revenant vainqueur (secret) | 4 | Return as an **Esprit** (section 6) then win the match. |
| `endplace_win` La Fin justifie les moyens | 3 | Win through the Lieu de la Fin (section 3). |
| `marathon` Marathonien | 2 | Be alive when the timer hits 0 (all living non-spirit participants). |
| `gladiator` Gladiateur | 3 | Win the Colisée duel. |
| `vengeful` Esprit vengeur | 2 | Kill your target as an Esprit. |
| `resurrect` Résurrection | 2 | Return as an Esprit (not the free return in survival). |
| `brumeux` Brumeux (secret) | 2 | Spend 10+ s in the Brume then come back inside. |
| `lastlaugh` Le dernier rire (secret) | 3 | Kill a player while you are at ≤ 0.5 heart. |
| `kamikaze` Kamikaze (secret) | 3 | Kill someone and die on the **same tick** (two players hit each other with TNT/arrows at the same time; both get it). |

### 4.4 Discs (1 coin each, only during a match)
`disc_13`, `cat`, `blocks`, `chirp`, `far`, `mall`, `mellohi`, `stal`, `strad`, `ward`, `11`, `wait`, `otherside`, `5`, `pigstep`, `relic`, `creator`, `creator_music_box`, `precipice`.
Test: during a running match, put a disc in a jukebox (survival, from the main hand). The matching advancement unlocks. Outside a match: nothing. A disc is tracked from the last tick it was held in the main hand; test with the disc in the **main hand**, not the offhand or a hopper. Not covered: newer discs without an advancement file (add them in `tools/gen_advancements.py`).

### 4.5 Secret odd deaths
| Id | Coins | How |
|---|---|---|
| `odd_cactus` Câlin | 1 | Die touching a cactus. |
| `odd_berry` Baies amères | 1 | Die in a sweet berry bush. |
| `odd_magma` | 1 | Die standing on magma. |
| `odd_campfire` Bien cuit | 1 | Die on/in a campfire. |
| `odd_freeze` Congelé | 1 | Freeze to death in powder snow. |
| `odd_misc` Mort ridicule | 2 | Die to lightning, in the void, suffocated in a block, or by starvation. |
| `own_trap` Piège maison | 2 | A trap/explosion death with no living participant within 40 blocks. |
Each is a **heuristic** from the death position and state; the "cause" shown to players is unchanged (still claimable). Verify there are no false positives: a normal fall or a PvP death must not unlock any of them.

### 4.6 Manual claims
`/trigger claim` shows a menu: **Architecte** (`house`, 2), **Guilde** (`guild`, 3, formed an alliance). Each claim pings the admins (`/tag <admin> add muerte.admin`) with [Valider] [Refuser].
1. No admin online: "Aucun admin en ligne".
2. Claim, then claim the same again: "demande deja en attente".
3. Admin clicks Valider: the advancement is granted, the player gets the toast and coins. Refuser: refusal message, can claim again.
4. A non-op clicking the buttons is refused by the server.
5. Claiming something already unlocked: "Deja obtenu".

### 4.8 Succès tree and places
Tree: each Succès has a parent (see `PARENT` in `tools/gen_advancements.py`). Category nodes (`cat_weapons`, `cat_indirect`, `cat_music`, `cat_places`, `cat_subway`, `cat_odd`) have no coins and unlock silently with their first child. Children of `win` (`naked`, `w_netherite`, `w_halfheart`, `speedrun`, `pacifist`, `exterminator`) and of `resurrect` (`vengeful`, `revenant`) are **blocked**: `ach/try` refuses to grant them until the parent is owned (`ach/gate/<id>`). Everything else sits under `join`. Check: `/advancement revoke <you> only muerte:win`, then win with no armor in a match: `win` comes first, `naked` follows in the same call. Secret ones (rare discs, `cat_odd`, places other than tower/stations) stay invisible until earned.

Places: stand at each spot and run `/function muerte:place/at_temple`, `at_tomb`, `at_tower`, `at_catacomb`, `at_station_<color>` (16 wool colors). Each is also added to the Lieux de la Fin (`endplace/list`), re-running one replaces its position. `place/list` shows the ids, `place/remove {id:"temple"}` removes one. In a running non-test match, a living non-spirit participant within 8 blocks gets `place_<id>` (checked once per second). Not in test mode, not outside a match. `place_stations_all` (Usager du métro, 3 coins) is granted by `place/check_all` once the player owns the 16 `place_station_<color>`. A player already standing within 8 blocks of a place when the match starts (e.g. teleported there by the previous winner) gets nothing until they have left every place (`muerte.place_armed`): start a match next to a place, check no `place_*` is granted, walk away and come back, check it is.

### 4.7 Payment and edge cases
1. Coins earned in a match arrive after the match ends (after the winner coins) and within about 5 s.
2. The same advancement cannot give coins twice (revoke it to retest).
3. Dead players, players who left before the end, and non-participants who claim `Architecte` outside a match are paid.
4. Disconnect with pending coins, reconnect later: coins arrive within 5 s.
5. If the portrait lookup fails, the player gets "Impossible de lire ton pseudo" (every 5 s until it works) and keeps the pending coins.

## 5. Colisée

Setup: stand at the two arena spawn spots and run `/function muerte:coliseum/set_a` and `/function muerte:coliseum/set_b`; `/function muerte:coliseum/enable`. Optional: stand at the "come back" spot (where the duel winner is sent) and run `/function muerte:coliseum/set_return` (`coliseum/clear_return` removes it). Fill the arena chests with farmed gear.

1. With fewer than 4 participants nothing happens on death (the feature stays out of the way). Check this with 2-3 players first.
2. With 4 participants (with fewer real players, set the cheat **after** `/function muerte:start/begin`: `/scoreboard players set $count muerte.participants 4`; `start/begin` recounts the registered players and overwrites any value set before): the first death gets "Tu es le premier duelliste", still a spectator. The second death: stay on the death screen a few seconds, then click Respawn. The player must **not** end up at their bed: they are teleported to the arena right after respawning (not before), and the 30 s countdown only starts once both are in the arena.
3. Both: adventure mode, full health, Resistance for 30 s, title "Colisée", boss countdown in the action bar. They can open the chests and equip. Hitting each other during the first 30 s does no damage.
4. After 30 s: "COMBAT !", dragon growl, PvP on.
5. Winner: totem effect, adventure → survival, "gagne le duel et revient dans la partie", tagged alive again (`/tag <winner> list`), counted in the alive total. If `set_return` was done, the winner is teleported to the come-back spot with the subtitle "Retour sur l'ile" and a Day-of-the-Dead effect at both the arena and the come-back spot (orange marigold dust, soul fire flames, souls rising, small candle flames, bell + respawn anchor + allay sounds); otherwise they stay in the arena and walk back through the nether portal. Their kill counts in the recap.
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
3. Stand 1.5 blocks away from where the counter should be, facing that spot, and run `/function muerte:shop/create` (check that the log has no "Failed to load function" error after `/reload`). A **desert priest** (cleric villager in the desert outfit, **no name label**) appears, facing you with his head level (not looking at the sky): it must not move, take damage or open a trade screen. `/function muerte:shop/remove` within 4 blocks removes it (and any old floating label).
4. Optional: `/scoreboard players set #price muerte.cell 3` (default 3), `/data modify storage muerte:config pact_model set value "muerte:pact"` once the resource pack model exists.

Buying:
1. Right-click the priest with fewer than 3 netherite coins: "Il faut 3 piece(s) netherite", villager "no". With 3 coins: coins are consumed and a **Pacte de Balca** (totem look, enchant glint, role-play lore about the oath of Balca and a **seal state** line: "Sceau neuf" (new), "Cellule 1") is given. `/function muerte:cell/list` shows cell 1 in state 3 with a lease of 4.
2. Buy again with a Pacte in the inventory or in the offhand: refused. With no cell ready: "Rupture de stock".

Using the Pacte (match with 2+ players, you enrolled). The Pacte must be **in a hand** (main or offhand) when you die. It is always destroyed on death, and the return is automatic (no menu):

1. **Killed directly by a player who is still alive:** you die normally (thunder, kill credited), the Pacte disappears from the ground, and, **after you click Respawn** (not before: you must not end up at your bed/world spawn), you are teleported to **your cell** as an **Esprit**: adventure mode, wither skull on your head, everybody else gets Darkness + a wither sound + "Un esprit est revenu d'entre les morts…". The cell is now state 1 (à remplir). Achievements: `resurrect` (and `revenant` if you later win).
2. In adventure mode check you can open the cell chest, take the gear, cannot break blocks. Leave through the portal to the island; the Brume doesn't affect you until you first enter the island. Spectators can follow you.
3. Kill your killer: totem effect, "Vengeance !", survival mode, skull removed, `vengeful` unlocked, the kill is counted.
4. **Indirect death** (fall, lava, Brume, explosion): the Pacte is destroyed and you stay a spectator, with the message "Si un joueur reclame ta mort, tu reviendras". Another player clicks "Reclamer le point": you come back **at once** as an Esprit whose target is **the claimer**. If nobody claims within 5 min: "Personne n'a reclame ta mort : le Pacte est perdu", and the cell goes back to state 2 (prête; its gear is untouched).
5. **Killer already dead** at the moment of the return (they died on the same tick or you were claimed by someone who already died): you come back as a normal player in survival, no skull, no target.
6. More variations:
   - Pacte in the inventory only (not in a hand): the death is a normal one, the Pacte drops on the ground like any item (stealable, still valid if someone holds it when they die).
   - Pacte in the offhand: works.
   - **Only two participants** (`$count` 2): dying with the Pacte gives "Balca se detourne : a deux, nul esprit ne revient", no Esprit, and the Pacte is **not** consumed.
   - **Refresh outside matches / outside the hand:** after a match ends, any Pacte in a player's inventory (not only in hand) switches to the new seal state within 1 s (lore line and model). **Dead Pactes are never left looking alive:** a Pacte whose lease ended (or whose cell was re-sold) in a player's inventory is replaced within 1 s by an inert **Sceau brisé** (gray name, "Le serment de Balca est rompu"; it does nothing). The same replacement happens in a **chest, trapped chest or barrel** (including double chests) the moment a player opens it, so the dead Pacte already shows as Sceau brisé when the GUI is on screen (check: put a Pacte in a chest, let its lease run out, open the chest: it must read Sceau brisé; if it shows the old Pacte for one frame, report it). A merely out-of-date but still valid Pacte in a chest keeps its old state line until it enters an inventory. Not possible from a datapack: refreshing items in chests that nobody opens, or on hover. The cell's lease drops by itself at each real match end, so a forgotten Pacte never locks a cell for more than 4 matches.
   - Holding the Pacte at match start prints a short role-play line and updates the item's state line/model: new → "Sceau neuf" (4 matches left), then "Sceau fissuré", "Sceau effrité", "Sceau mourant" ("c'est sa derniere partie") after each match. Models come from `muerte:config pact_models` (totem by default; `/function muerte:pact/use_pack` switches to the Pacte textures that live in the coins texture pack (`Enta12/coins-texture`, `assets/muerte/`)).
   - The spirit dies again: skull destroyed (no drop), becomes a normal spectator.
   - Two Pacte holders dying on the same tick: each uses their own cell.
   - Last normal player + a spirit alive: the normal player is considered the last survivor and `muerte:end` accepts them; the spirit doesn't block the end, and can't win at the end place.
   - The match ends with a spirit alive: skull removed, back to survival.
   - Lease: finish 4 matches without ever using a bought Pacte. After the 4th, cell 1 is state 2 again and the old Pacte no longer works (die holding it: nothing happens, the item stays on the ground as a normal item).
   - A Pacte bought while a match is running works in that match.

## 7. Cross-feature edge cases

1. A Pacte holder is one of the first two deaths with the Colisée on: they go to the arena, the Pacte isn't used and the item stays on the ground.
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
3. A kills B, then `execute as <A> run function muerte:end`. Expected: normal win flow (title, tp, recap) **but**: no coins in anyone's inventory, `/function coins:winners` has no new entry, no achievement toast/message (e.g. "Survivant" / "Bienvenue"; `/advancement revoke` not needed, none is granted, also none from the Pacte/Brume/manual flows), `muerte.ach_coins` stays 0, Pact leases unchanged, streak of A still 2. `$dry muerte.state` is back to unset/0 afterwards.
4. `admin/test` with nobody enrolled: refused, and `$dry` is not left on (`/scoreboard players get $dry muerte.state` → no score or 0).
5. A real match afterwards pays normally.

### 9.3 Bilingual help

1. `/trigger help` as player: French help (no `/function` needed, works outside a match too). The streak at the bottom reads 0.
2. Click `[English]` (= `/trigger help set 2`): English help. `/trigger help` again: still English (stored). Click `[Français]` (`set 3`): back to French.
3. Another player keeps their own language. Reconnect / `/reload`: language kept. `admin/reset` / `cleanup` do not reset it.
4. `/trigger help` can be used repeatedly (re-enabled every tick).

### 9.4 Win-streak bounty

Rule (direct kills only, cap 64 coins): after a win, the winner's streak is +1; every other participant of that match drops to 0; absentees keep theirs. Killing a player with streak `n` directly (which also resets their streak to 0 on the spot) pays the killer `2^min(n,cap)` coins instead of 1 (1→2, 2→4, 3→8 … cap `#cap muerte.wins`, default 6 → 64), paid at the end with the usual kill coins.

1. Match 1 (real, not test): A wins. Check `/scoreboard players get <A> muerte.wins` = 1, B = 0. A got the normal win coins.
2. Match 2: at the start, chat announces "[Prime] A (serie : 1) vaut 2 pieces ! / is worth 2 coins!". B kills A: bounty message in both languages, killer title unchanged ("+1 kill"). End the match with B as winner: B receives 2 (bounty) netherite coins for that kill + the winner coins. Count them in the inventory (portrait = B's name). A = 0, B = 1.
3. Streak 2 / 3: `admin/wins_set {player:"<A>",value:3}`, new match, B kills A: 8 coins for that kill. Value 10 with default cap: still 64.
4. `admin/wins_cap {value:2}`: value 3 now pays 4 coins. Restore with `{value:6}`.
5. Winner with streak ≥ 2 → chat "enchaine N victoires".
6. Edge cases:
   - **Cap:** with the default cap 6, a streak of 6, 7 or 10 always pays 64 coins for the kill (never more). Check the sum arrives correctly in one `coins:give` (several stacks of coins are fine).
   - Killed by the Pacte flow: a streaker killed directly by a player who then claims/returns as an Esprit still pays the bounty once to the killer, and the streaker's streak is reset to 0 at the moment of the kill, even if they come back as an Esprit and win later (their streak restarts at 1).
   - Streaker dies of fall/lava/Brume and another player **reclaims** the point: **no bounty** (direct kills only; avoids farming via environment deaths).
   - **Bounty is consumed:** after B kills A (streak 2), `/scoreboard players get <A> muerte.wins` is 0 immediately. In the next match, killing A pays a normal 1 coin and no "[Prime]" announcement is made for A at the start. A's streak starts again at 1 only if A wins a match.
   - Streaker killed once, revived as Esprit and killed again in the same match: bounty paid once (`muerte.bountied`).
   - Streaker does not take part in the next match: keeps the streak. Takes part and loses: 0 at the end of that match.
   - Match cleaned with `admin/reset` mid-way: streaks unchanged (not awarded, not lost).
   - Test match: streaks never change.
   - Two kills on different streakers by the same player: both bonuses stack in the final payout.
   - ⚠ The killer's total coins at the end = kills + bonus (`end/reward_one`); verify with 1 normal kill + 1 bounty kill = 1 + 2 = 3 coins.

### Lieu de la Fin: win flow
Reach the end place (radius 3 blocks; the win message must appear only once) while alive after 0: the winner gets a clickable **[Se teleporter au point final]** message (if `endpoint/set` was done; otherwise the game ends immediately). Clicking teleports them, then resurrects everyone, pays the netherite coins and closes the game, as with the last-survivor flow.

## Nametag under a head
Put on any mob head or skull (zombie, creeper, skeleton, piglin, dragon, player head) in the helmet slot as a participant: the floating nametag above you must disappear for other players. Remove it: the nametag comes back. An **Esprit** (wither skeleton skull) has no visible nametag either. The tab list entry (colored "*" prefix) is unaffected. If the nametag stays visible, check that the player is in team `muerte.i<id>` (`/team list`) and that `#minecraft:skulls` contains your head.

### Cost check (Pacte refresh)
Every second each player costs one inventory check unless they carry a Pacte; only carriers run the 16-cell loop (about 100 commands). A chest/barrel open costs one ray (<= 60 steps) plus 27 slot checks, once per opening. With 10 players this is well under 1 ms per tick: check `/tick query` (or spark) during a match with several players and Pactes in inventories; the mean tick time must not move noticeably.

### Reclaim: never your own death
With an indirect death (e.g. `/kill` yourself) and another player alive: click "[Reclamer le point]" or `/trigger reclaim` as the dead player. Expected: "Tu ne peux pas reclamer ta propre mort", no kill point, no Esprit return (even with a Pacte waiting). With two indirect deaths A (older) and B, A clicking claims B's death (never A's own), and vice versa.

### Help text and admin message
`/trigger help` no longer lists a `/trigger pact` (it never existed: the Pacte works from the item held in hand). It describes the Pact of Balca and lists all claimable achievements. With nobody tagged admin, `/trigger claim` now says how to become one: `/function muerte:admin/me` (op) or `/tag <name> add muerte.admin`.

### Skin zombies (not tested in game)
Skins are shown by the **Entity Texture Features (ETF)** client mod (Fabric/NeoForge 26.3) plus the `coins-texture` resource pack. Without ETF players see a vanilla zombie (the intended fallback). The datapack only puts the zombie in the team `muerte.zs_<id>`; ETF matches it with `teams.N` in `assets/minecraft/optifine/random/entity/zombie/zombie.properties` (textures are numbered: `textures.1=2` means `zombie2.png`).
1. `/function muerte:admin/zombie_chance {value:1000}` (100 %), then `/summon zombie` in or out of a game. Expected: `/team list` shows the zombie in `muerte.zs_enta12`; with ETF it has the Enta12 skin, without ETF it is vanilla; normal zombie health (20), normal hitbox and behaviour.
2. It wears armor and items, despawns and dies like a normal zombie. Nothing invisible, no mannequin.
3. `zombie_chance {value:0}`: no more skin zombies. Baby zombies and jockeys never get a skin. Rolling happens once per zombie, in or out of a game.
4. If the skin does not show with ETF: check the ETF log and that the rule `teams.1=muerte.zs_enta12` loaded. Plan B: a `name` rule on the entity name.
5. Several skins per player: `zskin/add {id:"enta12b",player:"Enta12"}` after adding the texture with `tools/add_zombie_skin.py enta12b <png>` in coins-texture. A player's odds are proportional to `#base + deaths` (`#base` defaults to 0: strictly proportional; while nobody has any death every player counts the same) (`/scoreboard players get Enta12 Deaths`: the vanilla `Deaths` scoreboard, deathCount criterion), split between their skins by `weight`. Register 3 players with deaths 0/10/100 and spawn ~200 zombies: the split follows the deaths.
6. Boss / gear: normal health by default; `zskin/set_health {id:"enta12",health:100}` makes a boss, `zskin/reset_health` undoes it; optional `equipment:{head:{id:"iron_helmet",count:1},mainhand:{id:"iron_sword",count:1}}` in the stored entry.
7. `zskin/remove {id}`, `zskin/list`, `zskin/clear`, `admin/zombie_base {value:N}` (base weight, default 0).
8. Pacte shop priest: desert cleric, team `muerte.shop_balca`; with ETF he has the Balca skin (`villager.properties`), without ETF he is a vanilla desert cleric. The Avatar shop villager is a plains cleric.

### Avatars (non testé en jeu)
1. Admin : `/function muerte:shop/create_avatar` (bibliothécaire neige), `shop/remove` le retire. Prix : `/scoreboard players set #aprice muerte.cell N`. Au moins un `endplace/add`.
2. Avant la partie (état 0), avec des pièces netherite : clic droit → un zombie « Avatar de <nom> » apparaît à tes pieds, immobile et invulnérable. Il se transforme pendant 3 s façon zombie villageois guéri (tremble, particules de sorcière, sons de guérison), puis son skin apparaît (totem, son de fin de guérison). Pendant ce temps, le renvoyer au prêtre dit d'attendre. Refus sans débit : partie en décompte/en cours/en pause, nom absent de `zombie_skins`, pas assez de pièces. Un second clic n'achète pas : il envoie l'avatar existant.
3. Jeter casque, armure, arme à ses pieds : il les ramasse et les équipe (⚠ à vérifier : le ramassage avec `NoAI` ; sinon retirer `NoAI` et gérer l'immobilité autrement).
4. Reclic : l'avatar se téléporte à un Lieu de la Fin tiré au hasard (particules/son), devient normal (IA, vulnérable), garde son équipement. Reclic : « déjà parti ». Il ne despawn pas.
5. L'avatar survit à `admin/reset`, fin de partie, redémarrage de partie (identifiant `muerte.avatar` du joueur jamais remis à zéro). ⚠ Vérifier qu'il reste en place si son chunk est déchargé.
6. Un participant tué par un Avatar (≤ 6 blocs, aucun joueur tueur ce tick) : kill + prime pour le propriétaire s'il participe, Succès secret « Avatar » pour la victime, sauf si la victime est le propriétaire. ⚠ Le zombie attaque aussi son propriétaire : à tester.
7. `/trigger claim` n'a plus d'entrée Avatar (menu : Architecte, Guilde, Piege maison, Piegeur). Mode test : aucun Succès.

### Trap wording and claim-only trap achievements
- Indirect deaths with no recognised cause (the old default, wrongly shown as "piege") now print just "<player> est mort." with no reason in brackets; falls, lava, fire, drowning, Brume and explosion still print theirs.
- **Piège maison** and **Piégeur** are no longer granted automatically (not on death, not when a trap death is claimed). They are claimable like Architecte/Avatar/Guilde: `/trigger claim` menu now has [Piege maison] and [Piegeur]; an admin validates. Both are visible in the advancement tab (category "Morts indirectes" is now visible too). Check: die with nothing around, nobody gets "Piège maison"; claim it and validate: it is granted.
