# Progression, powers and weapons

## Confirmed progression model

Progression prioritizes discovery, new permanent capabilities and access to alternate routes over numerical growth. Permanent stat upgrades (such as max health or armor capacity) remain open; fixed stats are proposed for the first vertical slice. There are **no XP systems, ranks, character levels, or linear weapon upgrades**. Enemy combat tuning, weapon availability and optional rewards still need design. Never require a weapon variant for the main climb; the late gauntlet is a narrow exception for optional traversal barriers. The [main and optional routes](levels.md#routes-and-progression) define traversal progression.

## Permanent powers

**Confirmed.** Each eligible enemy type grants a specific signature power. The first successful [finisher](#manual-finisher-and-absorption) on that type permanently learns its power. Learned powers are retained and never replaced or lost when switching. Equip one at a time and cycle among learned powers whenever desired, including mid-combat. A normal kill does not forfeit a power; another eligible enemy of the type can teach it.

Powers can change combat tactics and unlock optional routes/shortcuts, sometimes in combination with a shift. **Confirmed source rule:** only player-originated powers can trigger power-specific environmental interactions. An enemy's version may affect combat targets, but must not activate traversal mechanisms or destroy environmental power gates. For example, an enemy pulse beside a destructible wall leaves it intact; a player pulse can break that wall. The first absorption's automatic pulse is player-originated and may open its demonstration wall. This preserves deliberate player discovery and prevents enemies from bypassing progression. They should be meaningfully distinct capabilities rather than stronger ranks of the same effect. The main climb will not require any power. The single confirmed pre-climb onboarding exception is the first area-pulse gate; see [opening progression](levels.md#opening-progression). Independent of enemy powers, the two [dimension-shift access unlocks](levels.md#shift-cycle-and-blending) grant cyberpunk and later biopunk, without ranks or XP.

**Open.** Final power roster, how many are needed, activation input/normal power cooldowns, active versus passive designs under the one-equipped rule, first automatic equipment versus player selection after absorption, and save/checkpoint persistence implementation. Permanent learning is retained in subsequent saves; reload restores the saved unlocks and other state under [checkpoints and death](#checkpoints-and-death). Persistence architecture remains open. **Confirmed traversal capability:** Area pulse can destroy a clearly identifiable wall to open a route. **Confirmed:** it is the first learned power, shown by its enemy before the player absorbs it. Its combat behavior and balance (earlier damage/knockback/stun concept) need testing. Dash remains a candidate. The first pulse lesson is separate from dimension shifting. See [opening progression](levels.md#opening-progression) and [prototype scope](scope.md#cathedral-shift-prototype). None of these powers are implemented.

## Manual finisher and absorption

**Confirmed.** Acquiring the sacrificial dagger unlocks a manually triggered finisher on eligible low-health enemies. The action is available regardless of the currently held regular weapon, consistent with its earlier role as a distinct ability. Show an unmistakable low-health cue through enemy behavior and a contextual input prompt. The player decides when to finish; there is no automatic leap on killing blows, no full-health execution, no long time-based cooldown, and no pause-to-confirm or replacement menu during ordinary combat. The [first absorption tutorial](#first-absorption-tutorial) is a staged exception with a pause to teach the direct finisher input; it is not a choice/confirmation menu.

- The first successful finisher on an eligible type unlocks its signature power permanently.
- Repeat finishers remain usable on eligible enemies; the same type cannot award duplicate unlocks.
- The drone calls out a new-power opportunity once per unlearned type, not every time another instance appears. Teaching the first absorption uses the same manual input as subsequent finishers, introduced through the [staged tutorial](#first-absorption-tutorial).
- Normal kills remain valid and do not lock the player out of that type's power.
- Prompt visibility and behavior must make the actionable window understandable at combat speed.

**Design rationale.** Target choice remains meaningful because the player chooses to finish rather than kill normally, while avoiding sunk-cost penalties and disruptive menus. The dagger is a practical tool even after all powers are learned.

**Open.** Finisher health threshold, range, eligibility (including bosses), animation commitment/interruption, repeat finisher combat payoff, and any brief recovery. The old universal automatic acquisition cast, long cooldown, rank reset, and full-health execution are superseded. The first pulse tutorial has the sole automatic power cast on acquisition. See [archive](concept-history.md#december-2026-pivot-archive).

## First absorption tutorial

**Confirmed sequence.** After the dagger pickup, teach the first stolen power through one isolated enemy using area pulse. The player sees a readable demonstration of the enemy's signature attack before learning it. At low health, pause the game world and show the correct controller or keyboard execution button; the player must press it to perform the finisher. No auto-leap or confirmation menu. On the successful execution, learn area pulse permanently and emit a pulse automatically. The following room with enemies contains three weak enemies positioned to make pulse useful when manually activated. A later required manual pulse wall gate teaches traversal and leads to the spell weapon, then the shifting unlock (see [opening progression](levels.md#opening-progression)).

**Provisional encounter details.** Make the first room small enough for the automatic pulse to hit a nearby clearly breakable wall, exposing a small reward alcove (e.g., a health item). The player sees the environmental effect before trying the power independently. Ensure the pulse is usable again by the next fight; tune its enemy-readable tell, effect radius, damage, knockback and recovery in play. Do not require taking damage to demonstrate the attack.

**Confirmed.** The freeze-and-input prompt occurs only during the first tutorial. The automatic power activation occurs only on the first acquisition of the player's first power (area pulse), not on acquiring any later new power, repeating a finisher, or switching powers. All subsequent finishers and acquisitions proceed in real time with powers activated manually. Enemy casts never activate power-specific environmental interactions; the first automatic player cast follows the player-originated rule in [permanent powers](#permanent-powers).

**Provisional implementation.** Automatically equip the first learned power (there is no other learned power yet) and teach its activation without another modal break. During this special encounter, guarantee the low-health prompt cannot be skipped by lethal overshoot (e.g., temporarily protect the target at the threshold); this is an implementation candidate, not a rule for ordinary enemies. If protection is not used, a reliable retry or another eligible enemy must let the player complete the required unlock. Normal kills must not permanently forfeit acquisition.

## Inventory and recovery items

**Confirmed direction.** Use a simple stack-based inventory (Verho and Queen's Domain are user references for the desired simplicity), not a detailed loot/gear management system. Collect recovery items into inventory, select/cycle consumables and activate the selected item with a dedicated quick-use input, without opening inventory mid-fight. Items can be used in any dimension regardless of origin. Plan item variety and total authored collectible quantities to fit inventory capacity; do not require players to discard, juggle slots, manage weight, or choose which useful items to leave behind because storage is full. Fixed item-type slots with sufficient stack capacity are a proposed implementation; precise limits and UI remain open.

**Confirmed presentation constraint.** Avoid Doom-style arcade pickup presentation, not ammunition or health pickups themselves. Place supplies where their presence makes sense in the environment; use grounded object presentation rather than conspicuous arcade markers or arbitrary arena resource placement. Exact collection interaction (manual, containers, etc.) remains open; the corporation does not routinely resupply prisoners (see [premise](premise.md#confirmed-direction)).

Recovery items come in three thematic forms based on the dimension in which they are found. Healing scales with maximum health, not a fixed absolute HP amount. Let H represent a yet-to-be-balanced percentage of maximum HP restored by the medieval item, and apply the other ratios to that percentage.

| Origin | Health restored | Additional effect |
| --- | --- | --- |
| Medieval | H (% of maximum HP) | None |
| Cyberpunk | 0.5 × H | Adds temporary health to a separate armor bar that absorbs damage before health; excess damage carries over to health. No time decay |
| Biopunk | 0.75 × H | Cures one ailment |

**Rationale.** Give different dimensions meaningful resource identity and choices besides raw healing. Armor absorbs incoming damage one-for-one before health, with any excess damage applied to health. It persists until damage depletes it and does not decay while exploring. Exact cyberpunk armor amount and cap; ailment types and cure selection; actual healing percentage, UI/bindings and exact inventory capacities remain open. No inventory capacity management as gameplay. Automatic health regeneration and any reward from executions (including healing) remain open. Weapon loadout spots remain weapon-only; inventory is not a return to XP, ranks or linear upgrades.

## Checkpoints and death

**Confirmed.** Use automatic checkpoints/autosaves, not mandatory manual save points. Choosing checkpoint reload restores the last successful checkpoint as a coherent snapshot, including the player's health, armor, ammunition, consumables, ailments, loadout and unlocked capabilities, the current dimension/blended pieces, and saved world state across dimensions (including enemies, collected items, shortcuts and destroyed walls). Preserve the recorded resources exactly; no checkpoint heal, ammunition refill, or enemy respawn on reload beyond restoring the saved encounter state. Progress since the last save can be lost on death.

**Proposed checkpoint placement.** Save at safe points before major encounters and after meaningful progression, not during active combat. Avoid replaying a completed major encounter after a subsequent unlock is saved. Exact triggers, save slot/quit behavior, and protection against unwinnable low-resource checkpoints remain open. This preserves resource choices and meaningful encounters without requiring a trip to a manual save point. Full save implementation is deferred beyond the first shift prototype.

**Provisional death-menu revision.** Offer checkpoint reload, earlier save reload (save history/slots open), or respawn into another accessible reality. Unlike a reload, the proposed respawn advances the reality and retains progression; destination, recovery, world state and anti-softlock rules remain open. See [chambers and respawn](levels.md#chambers-and-respawn).

**Provisional endings:** Track successful dimension shifts (including other-dimension respawns) and use broad thresholds to select different endings. Reloads restore the recorded counter; ordinary checkpoint reload does not count as a shift. Establish the required minimum and natural exploration counts through playtests before setting thresholds. Avoid treating exploration as a bad ending; exact story outcomes and feedback remain open.

## Arsenal

**Confirmed retained direction.** Begin unarmed, then discover the medieval crossbow as the first weapon unlock. The sacrificial dagger is the next weapon pickup and becomes the off-hand melee weapon, replacing the starting punch and enabling finishers. The next acquired weapon is the spell (the original spell weapon idea restored), an ammo-free main-hand alternative distinct from stolen enemy powers. The issued-pistol opening and prior shotgun-first alternative are superseded; exact spell attack, cadence and balance remain open. See the [opening progression](levels.md#opening-progression) for their proposed pacing and placement. The prior fixed-role arsenal and variants can inform combat, but the old themed award schedule is superseded.

**Provisional candidates carried from earlier design.** Pistol, dagger, rifle, shotgun, shield-compatible one-handed variants, sniper rifle, sawn-off shotgun and larger two-handed melee variant. The [riot shield](combat.md#shield-compatibility) is confirmed as a later optional equipment unlock; its exact placement and equipment details remain open. Bio launcher, railgun, grenades, lightning and other old equipment ideas require review; none are release promises. The original spell/lightning weapon is restored as above; exact effect and distinction from enemy powers need design. Traversal gear such as jump boots is not part of the active weapon progression.

**Confirmed ammo economy.** Teach finite ammunition with the crossbow. Find bolts in plausible environmental locations; bolts that hit an enemy are automatically recovered when the player comes close to that dead enemy. Missed bolts are not recoverable. Recover each eligible bolt once, not repeatedly. Spell and melee remain ammo-free fallbacks. Enemy repopulation and other enemy drop rules remain separate from ammo supply; see [reality persistence](levels.md#chambers-and-respawn). Energy pistol is a later candidate, not starting gear; its energy constraint is open.

**Confirmed thematic ammunition direction.** Cyberpunk and biopunk/demonic bolt alternatives offer combat sidegrades. Extend the shared ammunition-family principle to later ranged weapons where appropriate (e.g., medieval nail-like shot for the proposed shotgun), with different appearances and combat properties but compatible with the intended weapon family. Exact ammo types, selection, effects and balancing remain open. No crafting system in current scope.

**Confirmed power gauntlet direction:** A late equipment unlock shortly after the initial biopunk visit, likely in cyberpunk (exact placement provisional). Heavy punches and knockback; stronger against barriers than area pulse, including rare reinforced walls the pulse cannot break. These are largely optional; no mandatory gauntlet gate is approved, and it must not replace the required introductory pulse lesson. Launching loose props such as explosive barrels and exact speed/recovery tradeoffs remain provisional. Main-hand versus off-hand assignment remains open. See [route rules](levels.md#routes-and-progression).

## Weapon loadouts and variants

**Confirmed.** Variants are combat sidegrades, not linear power increases (the gauntlet has a specific optional traversal exception): trade one combat function for another (e.g., sightline/range versus handling, not a universal better rifle). Select or change the weapon loadout/variants only at designated locations in the map; those locations serve weapons, not powers. Switching among already carried weapons during play is distinct from changing the loadout; see [combat](combat.md#weapon-switching).

**Provisional candidates:** Two-handed dagger-derived weapons and longer-reach spear variant; one-handed variants of crossbow and shotgun; exact slots, dual wielding and whether off hand is restricted to melee/defense remain open. Do not assume every combination is supported.

**Open.** Final weapon and variant roster, which locations grant access, any economy, how many weapons may be carried, wheel layout, ammo pickup rules and loadout UI. Health recovery item effects are defined in [inventory and recovery](#inventory-and-recovery-items); exact handling remains open. No XP/rank pickups, hub upgrade trees, or mandatory weapon-specific gates.
