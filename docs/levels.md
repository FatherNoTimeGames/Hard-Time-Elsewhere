# Levels and hub

## Confirmed structure

Runs proceed through distinct levels, and the game has a hub. Each level has a dominant theme. Medieval, cyberpunk, science fiction, demonic, angelic, modern, and biopunk are candidate themes. A broad range lets level art, weapons, powers, and enemies draw from different genres. The working plan is four core levels with [theme-matched weapon unlocks](progression.md#themed-weapon-plan). The core level order is monastery, sci-fi, cyberpunk, then biopunk. An authoritarian homeworld level is a provisional finale.

Use height to change how players enter, observe, and fight in a space. A balcony can support a sniper, let a knife player get around a patrol, and give either player a way to drop to another route. The same room can support the different approaches described in [combat and stealth](combat.md).

## Opening level concept

**Provisional.** Start in a cathedral or monastery. As the player goes deeper, visual changes reveal that the site is used for occult worship. The medieval architecture and later details share a visual language with the [sacrificial dagger](progression.md#weapon-roster), found in the transition area after the first miniboss.

**Confirmed for the first art test.** Try a masked parallax effect inspired by *Boltgun*. Bright pink, violet, and blue patterns should appear to have depth below solid stone, shifting as the player walks past. Begin with a small patch on the approach to the sacrificial dagger, where signs of the cathedral's occult worship start to show. Use the player crossing the patch as a readability check.

**Open.** Tune how the distortion grows through the level and whether it reacts to the dagger.

**Confirmed.** Defeating the monastery's end-of-level boss unlocks [Lightning Bolt](progression.md#lightning-bolt).

## Confirmed transition sequence

A miniboss sits at the mid-level landmark. A boss caps the level. After the boss, the player enters the transition sequence at the start of the next level.

| Part of the incoming level | Environment |
| --- | --- |
| First room | Uses the previous level's theme. |
| Connecting hallway | Assets from the two themes visibly blend or gradually give way to each other. |
| Second room onward | The new level's primary theme takes over. |

A monastery could open into a machine complex. In the connecting shaft, bell ropes give way to cables and the same stone ribs continue as steel supports. A leap stolen from a creature upstairs could reach the catwalk on the other side. Keeping one recognizable feature through the transition makes the change readable during play and gives items from earlier stages a new context.

**Provisional.** Take the room-assembly idea from [Mortal Sin](concept-history.md#references-and-concept-shifts). Assemble levels from reusable authored rooms and vary encounters. Reuse the previous theme's room kit for the arrival room and spend the bespoke work on the blended hallway. Reuse geometry, traversal, and enemy behavior across themes where they fit. Test one pair of themes before building a larger set.

**Open.** Decide the opening level's treatment, room generation rules, transition pairings, and how much variety to author before 1.0.

## Encounter bypasses

**Provisional.** Stealth can let the player slip past some regular encounters and potentially bypass minibosses. Bypassing encounters means forgoing the XP those fights would provide. A player who skips too many may reach the required boss without enough in-run upgrades to beat it.

**Confirmed.** Defeat the end-of-level boss to advance. A stealth opener can help an assassin start the fight, and the boss must still be fought. See [assassination and backstabs](combat.md#assassination-and-backstabs).

**Open.** Decide which layouts support bypasses and how bypasses are tracked alongside encounter clears.

## Mid-level weapon hallways

**Confirmed.** The handcrafted mid-level transition area is reachable either by defeating the miniboss or by sneaking past it. Both routes let the player collect the [permanent weapon unlock](progression.md#weapon-roster) when it is still available.

**Provisional.** Treat the dedicated weapon room as a one-time reward space. Once the weapon is unlocked, omit that room from later runs.

**Open.** Decide what the mid-level route looks like once the dedicated weapon room is omitted.

## Random mode

**Confirmed.** Random mode unlocks after the player has beaten every level. In this mode, the theme changes from one room to the next.

**Confirmed level design requirement.** Build rooms so they can be assembled with differently themed neighbors. Use compatible room connections so the theme of the adjoining room can vary.

**Provisional.** Test room connections with a small set of layouts and at least two themes before expanding the room library.

**Open.** Decide how themes can recur later in a run and how to handle the authored boss, reward, and transition spaces when building a random run.

## Run scaling

**Confirmed.** Enemies start at their baseline power at the beginning of every run, regardless of the selected starting level. Enemy power grows with the rooms or encounters cleared in the current run. Each clear advances scaling by one step, including boss and miniboss clears. A uniform clear count makes the difficulty curve easier to tune. Scale enemy damage, encounter makeup, and enemy health. Give health less emphasis so enemies stay quick to kill as tougher combinations and harder hits raise the pressure.

**Confirmed.** At set thresholds in the current run's clear count, change which enemy types can appear. Later thresholds bring in tougher enemy types and more complicated combinations.

**Open.** Decide what qualifies as a clear, where the enemy roster thresholds fall, and how quickly each part of the difficulty curve grows.

## Hub

**Confirmed.** The game includes a hub, where players can spend currency to [unlock major weapon upgrades](progression.md#persistent-gear).

**Confirmed.** The player can initiate a return to the hub at most times, including during a run. Returning takes a relatively long animation so it is a poor escape option in active combat. Completing the return ends the current run. The return should feel like a natural conclusion to the expedition.

**Confirmed.** The interdimensional travel machine serves as the hub's doorway, level selector, and launch point for fresh runs. For levels with a predecessor, select the post-boss transition room that leads into the chosen level. Enemy power follows the [fresh-run baseline](#run-scaling) from that entry point.

**Open.** Decide which situations block return, what can interrupt the animation, and how to present run completion and the starting-level choices. Tune the return duration in play.

### Hub visual direction

**Confirmed art direction.** Build the hub around an open-looking observatory deck. Place physical stations around the floor and use a boundary wall roughly half the player's height. Above the wall, the view opens onto stars. Use the [Adeptus Mechanicus references](environment-references.md#hub-references) for worn industrial machinery and the ceremonial character of the equipment. Keep the travel machine and the stations grounded in physical hardware.

**Provisional.** A distant galaxy or distortion could interrupt the star field. The distortion can echo the [cathedral surface effect](#opening-level-concept). Communicate the connection through the environment. The implications are covered in the [story arc](premise.md#story-arc).

### Hub stations

| Station | Role |
| --- | --- |
| **Interdimensional travel machine** | The physical doorway where the player selects a destination and starts a run. |
| **Weapon fabricator** | A 3D-printer-like machine for purchasing and applying weapon upgrades, mods, and variants. See [persistent gear](progression.md#persistent-gear) for upgrade rules. |
| **Medical stasis tank** | Medical equipment with a distinct silhouette. Its gameplay and story role remain open. |
| **Encyclopedia terminal** | Opens an in-game reference screen where the player can look up documentation. |
| **Armory (provisional)** | A space for armor, clothing, and weapons. If the game adds character selection, classes, loadouts, or skins, access them here. |

**Open.** Decide what the encyclopedia covers and how entries become available. The armory's equipment rules and any character, class, loadout, or skin systems are open.
