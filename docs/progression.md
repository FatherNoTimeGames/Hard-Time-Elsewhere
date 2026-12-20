# Progression, powers and weapons

## Confirmed progression model

Progression is discovery, new permanent capabilities and access to alternate routes, not numerical growth. There are **no XP systems, ranks, character levels, or linear weapon upgrades**. Enemy combat tuning, weapon availability and optional rewards still need design. Never require a weapon variant to traverse an environmental obstacle; the [main and optional routes](levels.md#routes-and-progression) define traversal progression.

## Permanent powers

**Confirmed.** Each eligible enemy type grants a specific signature power. The first successful [finisher](#manual-finisher-and-absorption) on that type permanently learns its power. Learned powers are retained and never replaced or lost when switching. Equip one at a time and cycle among learned powers whenever desired, including mid-combat. A normal kill does not forfeit a power; another eligible enemy of the type can teach it.

Powers can change combat tactics and unlock optional routes/shortcuts, sometimes in combination with a shift. They should be meaningfully distinct capabilities rather than stronger ranks of the same effect. The main climb will not require any power. A single early area-pulse teaching gate before shifting is available is proposed but not yet agreed; see [opening progression](levels.md#opening-progression).

**Open.** Final power roster, how many are needed, activation input/normal power cooldowns, active versus passive designs under the one-equipped rule, first automatic equipment versus player selection after absorption, and save/checkpoint persistence implementation. Permanent learning is the requirement; persistence architecture and death handling are not yet chosen. **Confirmed traversal capability:** Area pulse can destroy a clearly identifiable wall to open a route. **Provisional:** it is the first learned power; its combat behavior and balance (earlier damage/knockback/stun concept) need testing. Dash remains a candidate. The first pulse lesson is separate from dimension shifting. See [opening progression](levels.md#opening-progression) and [prototype scope](scope.md#cathedral-shift-prototype). None of these powers are implemented.

## Manual finisher and absorption

**Confirmed.** Acquiring the sacrificial dagger unlocks a manually triggered finisher on eligible low-health enemies. The action is available regardless of the currently held regular weapon, consistent with its earlier role as a distinct ability. Show an unmistakable low-health cue through enemy behavior and a contextual input prompt. The player decides when to finish; there is no automatic leap on killing blows, no full-health execution, no long time-based cooldown, and no pause-to-confirm or replacement menu.

- The first successful finisher on an eligible type unlocks its signature power permanently.
- Repeat finishers remain usable on eligible enemies; the same type cannot award duplicate unlocks.
- The drone calls out a new-power opportunity once per unlearned type, not every time another instance appears. Teaching the first absorption uses a staged encounter, with the same manual input as subsequent finishers.
- Normal kills remain valid and do not lock the player out of that type's power.
- Prompt visibility and behavior must make the actionable window understandable at combat speed.

**Design rationale.** Target choice remains meaningful because the player chooses to finish rather than kill normally, while avoiding sunk-cost penalties and disruptive menus. The dagger is a practical tool even after all powers are learned.

**Open.** Finisher health threshold, range, eligibility (including bosses), animation commitment/interruption, repeat finisher combat payoff, power acquisition effect and any brief recovery. The old automatic power cast, long cooldown, rank reset, and full-health execution are superseded/deferred rather than inherited. See [archive](concept-history.md#december-2026-pivot-archive).

## Arsenal

**Confirmed retained direction.** The corporation issues a basic pistol and the sacrificial dagger is acquired in the world as a melee weapon and the prerequisite for the finisher. The dagger is the first weapon pickup (after the issued pistol); it remains an actual melee weapon as well as unlocking the finisher. The next acquired weapon is a firearm (shotgun is an example, not a locked choice). See the [opening progression](levels.md#opening-progression) for their proposed pacing and placement. The prior fixed-role arsenal and variants can inform combat, but the old themed award schedule is superseded.

**Provisional candidates carried from earlier design.** Pistol, dagger, rifle, shotgun, shield-compatible one-handed variants, sniper rifle, sawn-off shotgun and larger two-handed melee variant. Bio launcher, railgun, grenades, shield issue timing, lightning and other old equipment ideas require review; none are release promises. Lightning could be reconsidered as an enemy power, not a boss/level unlock or upgrade tree. Traversal gear such as jump boots is not part of the active weapon progression.

## Weapon loadouts and variants

**Confirmed.** Variants are combat sidegrades, not power increases: trade one combat function for another (e.g., sightline/range versus handling, not a universal better rifle). Select or change the weapon loadout/variants only at designated locations in the map; those locations serve weapons, not powers. Switching among already carried weapons during play is distinct from changing the loadout; see [combat](combat.md#weapon-switching).

**Open.** Final weapon and variant roster, which locations grant access, any economy, how many weapons may be carried, wheel layout, ammo/health pickup rules and loadout UI. No XP/rank pickups, hub upgrade trees, or mandatory weapon-specific gates.
