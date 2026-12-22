# Combat and stealth

## Confirmed combat direction

Retain deliberate Doom-like first-person action: responsive movement, impactful firearms and melee, readable enemy silhouettes, telegraphs, lines of fire and room geometry. Favor a manageable number of threats and deliberate decisions over hordes or twitch execution. Chunky low-poly enemies and pixel textures support combat readability. The player may [switch learned powers](progression.md#permanent-powers) during fights; voluntary shifting during combat requires reaching a [shifting chamber](levels.md#chambers-and-respawn). There is no XP/rank grind to support the combat loop.

Use height, cover and different approaches across the [interconnected geography](levels.md). Make rooms approachable from different angles and allow space to learn enemy patterns. Weapon variants change fighting style, while traversal choice belongs primarily to shifting and powers; rare optional gauntlet barriers are an exception.

## Baseline movement and sprint

**Agreed direction.** Responsive, moderate walking and strafing with unlimited sprinting as a traversal aid, not a stamina system. Firing or entering aim must cancel sprint and return the player to normal movement; sprinting cannot persist while firing/aiming. Keep combat movement predictable and make backtracking less tedious.

**Provisional starting kit.** Modest normal jump and crouch for stealth/low passages; reserve special dashes/dodges for learned powers; omit sliding and mantling initially. Test the baseline movement speeds, jump, acceleration and camera response on controller.

**Provisional sprint controls and feedback.** Hold-to-sprint by default with a toggle option. End toggle sprint when movement stops, and cancel on crouch or execution as well as the confirmed firing/aim actions. Do not automatically resume sprint after canceling an aimed or fired action without an intentional sprint input (test hold re-arm behavior). Give unmistakable sprint feedback, e.g. lowered weapon pose, with restrained camera bob/FOV changes. Exact controls and animations remain open.

## Introductory enemy roles

**Confirmed.** The two pre-dagger enemies are a straightforward melee pursuer with readable telegraphed close-range attacks and a ranged attacker with visible, avoidable projectiles. The first teaches spacing/strafe; the second teaches cover and target prioritization. Together they create pressure without complex individual AI. Introduce weak encounters during the unarmed opening, then ranged combat after the crossbow discovery; exact placement of the two enemy roles is open. Reuse those roles together in the larger encounter; see [opening progression](levels.md#opening-progression). A separate pulse-bearing third type appears in the isolated first absorption encounter after the dagger is acquired. Enemy visual designs, exact attacks/timing, stats, miniboss and whether the early types have learnable powers later are open.

## Enemy families by dimension

**Confirmed thematic direction (December 22):** use a mixture of distinct native or thematic threats rather than a single universal enemy faction. Medieval begins with classic skeletons, giant insects, ghosts and beasts; as the player approaches and enters the suspended landmark, soldiers and monsters become appropriate. Cyberpunk emphasizes a variety of robots; no human enemies there is the leading provisional direction. Biopunk/demonic features grotesque demonic and organic creatures. In the landmark, blend enemy themes into new hybrid designs alongside mixed encounters. The exact enemy origins, allegiances, nature of medieval soldiers, causes of hostility and specific roster are open; do not assume every hostile is a transformed human or a product of corporate experimentation.

**Scope guard:** these are full-game art/encounter families, not a commitment to implement every example in the vertical slice. Reuse common melee, ranged and other combat behaviors where suitable while maintaining readable silhouettes and meaningful attack differences. The existing [introductory roles](#introductory-enemy-roles) and dimension-specific persistence rules are unchanged. Hybrid enemies do not inherently require new AI, cross-dimensional pursuit or additional powers. Exact selection and mechanics remain open.

## Enemy armor and hit regions

**Confirmed direction (December 21).** Enemies can have localized armored hit regions with straightforward damage resistance and visibly exposed regions; no separate enemy armor pool or complex destructible armor requirement. Conventional ranged attacks can reward precision against exposed regions; cyberpunk [armor-piercing bolts](progression.md#arsenal) reduce the penalty when hitting armored regions. Use a small set of authored hitboxes and readable visuals. Exact regional damage multipliers, critical rules, resistance values and spell/finisher interactions remain open. The armor-piercing ammo remains a sidegrade, not a progression gate.

## Dimension-specific encounters

**Confirmed direction.** Ordinary enemies belong to their own dimensions. Corresponding areas should generally contain encounters of comparable scope, placement and difficulty, while enemy types, individual positions and behaviors may differ. Shifting to an unengaged counterpart does not transfer aggression from the previous version; its enemies use their normal detection behavior. The player can use a shift to gain breathing room, but should not find an empty equivalent route merely because they changed dimensions.

**Confirmed persistence (December 21).** Previously defeated enemies stay defeated in their own dimension across revisits, voluntary shifts and other-dimension death-respawns. No routine encounter repopulation, including milestone-based respawns, is planned. Each version's encounters are independent; clearing one does not clear the others. The aim is to reward clearing routes and avoid repeated fights during [purposeful backtracking](levels.md#backtracking-and-shortcuts), rather than use respawns to replenish ammunition. A save/checkpoint reload restores the recorded encounter state, not the latest state. See [checkpoints and death](progression.md#checkpoints-and-death).

**Retained survivor behavior (details under review for chamber travel).** Living enemies break pursuit of the absent player and return toward their original encounter positions. On returning, the player finds the surviving enemies rather than a newly spawned fight. Persistence of damage/health is the intended starting rule; live-shift regeneration rules remain open. This prevents pursuers from remaining unrealistically stranded, without making every encounter mandatory. Intentional bypasses are legitimate; use [authored encounter gates](levels.md#routes-and-progression) selectively where required and test unintended progression skips.

**Provisional low-cost simulation.** Save a lightweight record of each inactive enemy (identity, home and last position, health/alive state, return route/progress and time absent). Disable its render, collision, full AI, animation and navigation processing while its dimension is inactive. Approximate return-to-home progress using elapsed time and authored waypoints or a cached valid path; restore the enemy at a plausible point, not inside a wall or player, if the player quickly returns. An instant reset to home is simpler but less convincing for immediate shifts. Compare approaches with a small playtest and measured tablet frame time/memory; avoid simulating all three worlds continuously.

**Open.** Return duration and whether suspicion persists, exact constraints on bypasses, position safety and attacks in flight when shifting, and how enemy encounter groups cycle with blended local geometry. Cross-dimensional pursuers may be introduced later as a distinct enemy type but are not required. See [world shift rules](levels.md#shift-cycle-and-blending).

## Weapon switching

**Confirmed retained direction.** Use a single weapon wheel with main-hand and off-hand categories for switching available weapon types during play; selecting their variants is restricted to [designated loadout stations](progression.md#weapon-loadouts-and-variants). RT attacks with the main hand; LB performs the contextual finisher or ordinary off-hand action as described below; aiming and other bindings remain under review. **Confirmed two-handed exception:** retain the off-hand action as a punch fallback while holding a two-handed weapon, with the later power gauntlet/fist also available as a fallback. The dagger and shield are not normally wielded alongside incompatible two-handed weapons. Resume the chosen compatible off-hand equipment when returning to one-handed weapons (proposed). Exact gauntlet fallback selection, attack animation and timing remain open. Off-hand equipment is melee/defensive, with ranged dual wielding deferred. Exact wheel invocation, quick swap, aiming, reloading and selection UI are **open**; prioritize controller readability and avoid conflating weapon selection with power cycling or world shifting.

**Confirmed off-hand progression.** The off-hand action starts as a punch, then attacks with the sacrificial dagger once acquired (with the two-handed fallback above). Before the crossbow, the player begins unarmed; the main hand subsequently uses the selected weapon. Finisher access is retained after dagger acquisition even when other equipment is selected; use the [configured dagger-family variant](progression.md#manual-finisher-and-absorption). **Confirmed contextual input:** LB executes an eligible targeted enemy within range (including in mid-air); otherwise it performs the ordinary off-hand action. The aim, shield block and other input mappings remain open. Off-hand type switches use the shared wheel; station-selected variants remain configured.

## Recovery and defense

The [inventory and recovery items](progression.md#inventory-and-recovery-items) page owns the confirmed three themed health effects and open rules for temporary armor and ailments. Ordinary finishers grant no resources; specialized equipment rewards are [proposed upgrades](progression.md#single-weapon-upgrade-proposal). Automatic regeneration remains open.

**Proposed controller layout (December 21):** RT primary attack, LT universal ranged aim-down-sights, LB off-hand use, RB tap quick-swap primary and hold to open a paused shared weapon wheel. Alternative under consideration: retain LT for off-hand use and add weapon-specific aiming for two-handed ranged weapons only, with LB off-hand quick-swap. The user prefers ADS for ranged weapons including pistol/SMG; the first layout better supports this and the one-handed starting crossbow. Neither full mapping is finalized; LB contextual off-hand use and execution are confirmed, including the first absorption tutorial. Any alternate layout must preserve that binding. A deliberately opened weapon wheel pause is distinct from the first absorption tutorial's one-time automatic freeze.

## Shield compatibility

**Confirmed.** Include the riot shield as a later optional equipment unlock, not part of the starting equipment. It introduces a defensive combat playstyle after the player learns movement, positioning and basic combat; it is never required for traversal or the main climb. The shield occupies the off hand, replacing ordinary dagger attacks, and can pair with compatible main-hand weapons. **Provisional variants:** a spiked or crudely dagger-mounted shield providing block and slower melee strikes than the bare dagger, with finishers retained (alternatively draw the dagger specifically for a finisher). Weapon-specific compatibility, attack/block bindings and whether a combined variant is needed remain open. **Open:** exact acquisition point, how it is selected within equipment/loadout rules, block/attack interaction, durability or other defense tradeoffs, and input bindings. See [arsenal](progression.md#arsenal).

The [power gauntlet](progression.md#arsenal) is confirmed as a late heavy-impact weapon with a narrow optional traversal exception. Off-hand availability is confirmed; main-hand availability, prop-launching and detailed combat interactions remain open.

## Detection and alert

**Retained design direction; details provisional for the pivot.** The existing stealth proposal uses sightlines, crouching, quiet lethal openings and local investigation after deaths; ordinary combat begins when quiet kills fail. Stealth should offer a different approach, not require ranks or damage upgrades. Evaluate these rules against chamber-based shifting before committing implementation:

| Opening attack | Prior rule to revalidate |
| --- | --- |
| Crouched and lethal in one hit | Nearby enemies investigate the location; only detected players are engaged. |
| Standing and lethal in one hit | The room alerts. |
| Target survives the opening hit | Target can cry out; room alerts. |

Prior direct detection proposal: standing players detectable in all directions within range, crouching narrows direct vision to a forward cone (about 90° as an initial test value). Investigations use a separate all-direction death detector. A dedicated sound/footstep system remains **deferred**. Detection ranges, line-of-sight blocking and how alert state follows shifting are **open**. Room-wide alert needs rethinking for interconnected spaces.

## Assassination versus finisher

**Retained stealth candidate.** A guaranteed lethal attack may show an Assassinate cue, factoring in predictable backstab damage, not random critical hits. Backstabs reward positioning regardless of stance. This is distinct from the [manual dagger finisher](progression.md#manual-finisher-and-absorption), which is now a low-health action used for power absorption and repeat eligible takedowns. No stealth or assassination implementation yet; exact rules and boss interactions remain open.

## Controls and combat feedback

**Confirmed development direction.** Controller first with keyboard and mouse alternatives; keep the Godot project modular, tablet-friendly, and frequently tuned values exposed in the Inspector. Power selection must stay accessible during combat without station visits; voluntary shifting requires a [chamber](levels.md#chambers-and-respawn) and remains usable during combat. Do not repurpose review-only controls permanently before designing the combat input map. Use clear contextual prompts rather than modal pauses for ordinary absorption; the [first absorption tutorial](progression.md#first-absorption-tutorial) is the sole teaching freeze and automatic cast. Enemy signature abilities serve combat and cannot activate the player's [power-specific environmental interactions](progression.md#permanent-powers). Exact bindings, power activation and movement options await prototype design. Current controls are only the [walkthrough controls](art-review.md#controls).
