# Project status

- **Milestone:** Dimension-shift pivot (documentation only)
- **Phase:** Travel design under review; existing cathedral art review retained. Next gameplay prototype is proposed, not approved.
- **Next task:** Review and resolve the [vertical-slice readiness decisions](scope.md#vertical-slice-readiness), starting with safe arrival and chamber interaction, then core combat; reconcile the [cathedral shift prototype](scope.md#cathedral-shift-prototype) before implementation approval.

## Implementation baseline

Reviewed default branch `main` at [`5d29eebb`](https://github.com/FatherNoTimeGames/Hard-Time-Elsewhere/commit/5d29eebb00336aa15e54d8c7ca522ca0c511f08e).

| Implemented in Godot | Designed only / absent |
| --- | --- |
| [Playable cathedral review](../game/review/art_review.tscn): 18 × 24 m room, aisle, medallion, two stairs, 3 m balcony/landings, placeholder materials, closed door markers and collision | Interconnected ascent and actual routes outside the room; three dimension versions, shifting, local blending, travel safety |
| [Walker](../game/player/walker.gd): analog walk/strafe, controller/mouse look, inspection speed, gravity/collision, Inspector tuning, reset; keyboard alternative | Combat, weapons, melee, enemies/AI, health, damage, stealth, finisher/absorption, powers, loadouts or persistence |
| [Review script](../game/review/art_review.gd): reset, guide and neutral/torchlit lighting toggle, controller-aware guide; [project](../project.godot) uses Mobile renderer | Story, drone dialogue, dagger pickup, hub, progression and final textures/models |
| [Synthetic traversal regression](../game/tests/walkthrough.gd) | Gameplay prototype tests |

## Recent decisions

- **Confirmed:** [Hands-off corporation](premise.md#confirmed-direction), no routine prisoner resupply; avoid Doom-style pickup presentation; ammunition pickups are welcome when plausibly located and presented in-world. [Item collection](progression.md#inventory-and-recovery-items) and other ammunition sources remain open.

- **Confirmed (December 21):** [Cloned bodies and delayed cloning reveal](premise.md#story-and-death); previous bodies remain behind, never encountered; cloning copies the body as-is without healing or alteration. Most [shifting chambers](levels.md#chambers-and-respawn) match locations across themes; respawn awakens at the counterpart of the last discovered chamber. Chambers are purposefully placed at major intersections, breakpoints and required shift locations, moderately frequent without fixed spacing.
- **Confirmed:** [Chambers are the sole voluntary shifting method](levels.md#chambers-and-respawn) throughout the game; other-dimension respawn is a separate death-menu choice. Unrestricted shifting superseded. Parallel-reality instances and shift-count ending thresholds remain provisional.
- **Confirmed:** [Chambers usable in combat](levels.md#chambers-and-respawn), no chambers inside boss/miniboss rooms; evaluate placement for exploits rather than a blanket combat lockout.

- **Confirmed:** [One interconnected three-version geography and direct destination selection](levels.md#shift-cycle-and-blending), readable ascent and optional power routes. Medieval initially, first unlock offers cyberpunk, later second unlock adds biopunk. Choose any other unlocked destination; no forced sequential cycle. Respawn must shift dimensions; reload options restore saved state. Per-piece blending remains, exact selected-destination mapping open.
- **Confirmed:** [Permanent powers, single equipped power, manual low-health finisher, no XP/ranks, weapon-only loadout spots](progression.md).
- **Confirmed:** [Dimension-specific encounters](combat.md#dimension-specific-encounters), generally comparable scope/placement/difficulty per version; independent aggression and defeats persist across revisits, shifts and death-respawns. No automatic repopulation. Surviving enemies return toward home while absent; implementation details and low-cost dormant-state simulation are subject to playtest.
- **Confirmed:** [Environmental persistence](levels.md#environmental-persistence): destroyed walls, unlocked doors/shortcuts, permanent mechanism changes and collected items persist independently per dimension through shifts and death-respawns; reload restores saved state. Blended object identity and transient states remain open.
- **Confirmed:** [Purposeful backtracking](levels.md#backtracking-and-shortcuts): meaningful returns, clear reason for a second backtrack, generally avoid further mandatory trips through explored regions; favor shortcuts and new dimension routes over repetition.
- **Confirmed:** [Riot shield](combat.md#shield-compatibility) is a later optional defensive equipment unlock, not starting kit or a traversal requirement; exact block/loadout behavior open.
- **Confirmed:** [Baseline movement and sprint](combat.md#baseline-movement-and-sprint): unlimited sprint, aiming and firing cancel it; proposed jump/crouch and hold/toggle behavior await test.
- **Confirmed:** [Deliberate combat and controller-first/tablet-friendly development](combat.md); retain [salvager, drone, dagger and shifting technology](premise.md).
- **Superseded:** Earlier separate-level roguelite, XP/ranks, power replacement and timed/modal execution, and hub-dependent upgrade/return structure. See [historical archive](concept-history.md#december-2026-pivot-archive).
- **Confirmed:** Slow opening; start unarmed, crossbow is the first weapon unlock after weak introductory encounters, then sacrificial dagger off hand and the ammo-free spell after pulse onboarding. Issued-pistol start superseded. Teach the pulse's destructible-wall traversal separately before unlocking shifting. [Opening progression](levels.md#opening-progression).
- **Confirmed:** Area pulse is the first power; the isolated enemy demonstrates it, then a low-health teaching pause prompts the manual finisher and automatic pulse. First reward-wall demonstration and three weak follow-up enemies precede the required manual pulse gate to the spell and shift unlock. This is the single onboarding exception to the optional-power main climb. See [opening progression](levels.md#opening-progression) and [first absorption tutorial](progression.md#first-absorption-tutorial).
- **Confirmed:** Pause only during the first absorption tutorial; automatic activation only on first-ever power acquisition. Enemy casts cannot trigger power-specific environmental interactions. [Power source rules and tutorial](progression.md#permanent-powers).
- **Confirmed:** [Inventory and recovery](progression.md#inventory-and-recovery-items): stack-based stored consumables, quick use/cycling anywhere, authored item availability fits inventory capacity so no capacity management. Healing scales off max HP: medieval baseline percentage, cyberpunk half plus armor that absorbs damage one-for-one before health, carries excess damage over to health and persists until depleted (no decay), biopunk three-quarter plus one ailment cure. Exact percentage, armor/ailment, capacities and automatic regeneration remain open. Ordinary finishers grant no resources.
- **Confirmed:** [Checkpoints and death](progression.md#checkpoints-and-death): automatic saves, checkpoint reload restores the coherent saved world and player state, resources preserved exactly; death-respawn instead sets 50% max health and zero armor while retaining all other player state and progression. Ordinary shifts do not heal. Safe pre/post-encounter placement proposed, full implementation deferred beyond first prototype.
- **Confirmed:** [Introductory enemy roles](combat.md#introductory-enemy-roles): basic melee pursuer, avoidable-projectile ranged attacker, separate pulse-bearing third type after dagger.
- **Provisional:** Miniboss, exact spell balance, tutorial reward (e.g., health), exact layout and short return to familiar geography.
- **Confirmed:** [Spell family](progression.md#spell-family): first spell is ammo-free single-target lightning with enemy-dependent stun, two other variants fireball (explosive/burn) and icicle (single-target freeze); no guaranteed headshot criticals. Starting stun cast/recast interval target is 3× stun duration; exact cast/cooldown division and status balance open.
- **Confirmed:** [One discrete shared upgrade per weapon family](progression.md#single-weapon-upgrade-proposal), available after all of its variants have been available for discovery; favor horizontal weapon discovery before crossbow upgrade. Target three choices per family (base plus two alternatives, count provisional), one secret reward. Dagger leech, gauntlet finisher/blast, shield armor, combined shield-dagger rewards, chain lightning/larger fireball/ice fan remain candidate effects. No base finisher resource reward, XP/ranks or upgrade trees; exact acquisition prerequisites and placement open. 
- **Prior confirmed baseline, under review for chamber/respawn travel:** [Shift safety](levels.md#shift-cycle-and-blending): reject solid-geometry overlap with in-world drone feedback; allow natural falling if support disappears.
- **Confirmed:** [Opening vertical slice](scope.md#opening-vertical-slice): medieval opening through first cyberpunk shift, cyberpunk-specific unlock and miniboss, secrets/alternate routes and a purposeful return to medieval; biopunk/blending tested separately. Exact unlock, boss mechanics, layout and duration remain open.
- **Provisional:** [One small cathedral prototype](scope.md#cathedral-shift-prototype); specific layout and safety implementation await testing. Independent loadable world sections and local persistent records are the proposed scale-up approach.

- **Confirmed:** [Off-hand progression](combat.md#weapon-switching): off-hand action punches initially, dagger after pickup; later shield occupies off hand. Two-handed weapons retain punch or later power-fist fallback rather than disabling the action. Exact gauntlet fallback selection open. Shield melee variants and drawing the dagger for finishers are proposed.
- **Confirmed:** [Ammo economy](progression.md#arsenal): crossbow teaches finite ammunition; bolts hitting enemies are recovered automatically near their corpse, misses are lost, supplies are grounded in the environment. Spell ammo-free; no crafting for now. Other ammo supply/drop rules remain open; no respawn-based replenishment.
- **Confirmed:** Dimension-themed ammunition sidegrades across compatible weapon families; no crafting, exact effects and types open. Late [power gauntlet](progression.md#arsenal) is stronger against walls than pulse, opens rare mostly optional reinforced barriers; likely found in cyberpunk after the first biopunk visit. Off-hand availability confirmed; main-hand availability and prop launching open; no mandatory gauntlet gate approved.

- **Confirmed:** Biopunk is also demonic; the origin of shifting is that reality, with purple/blue as well as red/bone in its palette. [Premise](premise.md#confirmed-direction) and [visual direction](levels.md#visual-direction).

- **Confirmed:** [Equipment selection](progression.md#weapon-loadouts-and-variants): one wheel with main/off-hand categories, stations select variants, RT main attack, off-hand melee/defense only; ranged dual wielding deferred. Two-handed weapons restrict incompatible off-hand equipment but retain a punch fallback. Proposed universal ADS on LT, off-hand action on LB, RB tap primary swap/hold paused wheel, and a one-handed base crossbow are pending confirmation; exact compatibility and wheel controls open.

## Open questions

- Landmark, second shift unlock's location and presentation, onset of blending, fall damage/lethal drops, enemy-body overlap during shifts, enemy return timing/alert state and encounter activation in blended areas, attacks in flight, transient world state and blended object identity during shifts.
- How to guarantee completion of the first low-health tutorial if the player would kill the enemy normally.
- Finisher threshold and animation/commitment, power selection input, concrete weapon sidegrades, weapon-specific hand compatibility, wheel controls and loadout spots.
- Exact recovery percentages, armor amount/cap, possible permanent stat upgrades (fixed stats proposed for the first slice), ailment design, inventory UI/stack limits (no management), and health regeneration and proposed upgraded finisher recovery details.
- Narrative cause of blending, story trajectory, exact chamber/respawn rules (blended mapping, pre-chamber and unmatched-chamber safety), ending thresholds, exact checkpoint triggers/low-resource safeguards and final release scope.
- How the prototype feels with the existing room scale, physical controller and actual tablet.

## Known issues / verification

Godot 4.8 headless import, startup and synthetic walkthrough pass on the pre-pivot tree, reconstructed and checked against its Git blob hashes. Tablet graphics, physical input, pointer capture, and graphical performance remain unverified. No gameplay or art files were changed by the documentation pivot. The cathedral doors are closed, and the room is placeholder art.

## Consistency audit

**Last full audit:** [`6d20df8e`](https://github.com/FatherNoTimeGames/Hard-Time-Elsewhere/commit/6d20df8ea53f9957f7e86117445427ffbb4020a8) (December 21, 2026; 20 commits since the prior audit). Reviewed all 12 Markdown pages, current versus superseded/provisional decisions, and 176 local links/anchors. All 41 non-Markdown tracked blobs match the previously audited tree, including Godot resource references and the playable review; previous headless verification still applies to that identical code/art tree, but was not rerun on this documentation-only pass. Tablet performance and physical controls remain unverified; external art-reference URLs were not individually re-fetched. Chamber/respawn travel and the prototype scope remain on design hold. Previous full audit: [`c01bf54e`](https://github.com/FatherNoTimeGames/Hard-Time-Elsewhere/commit/c01bf54e4b547e2bbd0aa66093c1fc28c0e6eac3). This record is the first subsequent commit. See the [counting procedure](README.md#maintenance).
