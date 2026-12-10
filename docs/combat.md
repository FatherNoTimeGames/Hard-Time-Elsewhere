# Combat and stealth

## Confirmed combat direction

Movement should feel smooth and quick in the spirit of Doom. Guns, a knife, and vertical spaces support different approaches. A rifle can exploit long sightlines and high ground, and a knife can be the basis for most of a run. Stealth should be viable with good positioning and build choices. A failed opening leads into fast first-person combat.

## Weapon switching

**Confirmed.** The wheel gives direct access to any unlocked regular weapon at any time, including during combat.

| Input | Result |
| --- | --- |
| Weapon wheel | Draw the selected weapon. |
| Quick swap | Toggle between the current weapon and the last distinct weapon used. |
| Next weapon | Draw the next unlocked weapon in wheel order. |
| Previous weapon | Draw the previous unlocked weapon in wheel order. |

## Shield compatibility

**Confirmed.** The sacrificial dagger is the shield-compatible melee weapon. The shield also pairs with compatible one-handed ranged weapons, including the starting pistol.

**Provisional.** The corporation issues a riot shield alongside the starter pistol.

## Usable equipment

**Provisional.** Add throwable grenades and one traversal tool, each usable without selecting it from the weapon wheel. Jump boots and a wrist-mounted grappling hook are the traversal candidates.

**Open.** Choose the traversal tool and decide where these items are found, how they are activated, and how uses recharge or replenish.

## Detection and alert

**Confirmed for the initial design.** Use sightlines for direct detection. Standing players can be spotted from any direction within sight range. Crouching narrows direct detection to a forward cone. Nearby enemies can investigate a crouched kill from any direction, simulating one consequence of noise through a death event. A dedicated sound and footstep system is deferred.

| Opening attack | Result |
| --- | --- |
| Crouched and lethal in one hit | Enemies inside their death-detection radius move toward the kill location. The kill triggers a local investigation. An enemy that sees the player can engage. |
| Standing and lethal in one hit | The whole room alerts and engages. |
| The target survives the opening hit in either stance | The target has time to cry out. The whole room alerts and engages. A quick follow-up shot still counts as a multi-hit kill. |

The one-hit requirement makes assassination a calculated risk. Opening on a target that survives gives up the quiet approach, even when the player was crouched. A local investigation can also open a route as enemies leave their posts.

**Provisional.** Start testing with a crouched vision cone of about 90°. The 360° death detector is separate from direct vision while crouched. Twice the normal sight range is one interpretation of the proposed detector and remains a tuning assumption. Test an immediate alert on a surviving hit.

**Open.** Decide how walls, floors, and room boundaries affect death detection, whether ordinary visual detection spreads to the room, and how multi-projectile attacks are grouped into one opening attack. Tune detection ranges and investigation behavior in rooms with height changes.

## Assassination and backstabs

**Confirmed.** Provide an **Assassinate** prompt or equivalent cue when an attack can kill in one hit on guaranteed damage. Include the applicable backstab bonus in that calculation and exclude random critical damage. Backstabs grant bonus damage regardless of stance. Crouching controls the alert response under the rules above. Reliable backstab damage gives knife builds room to invest in stealth and survivability as well as damage.

**Provisional.** Show the cue on the regular knife attack while crouched and in range, updating it if the target moves or turns. Start tuning around ordinary targets being reliable backstab kills and tougher targets rewarding knife upgrades. A quiet kill can produce normal enemy pickups through [regular progression](progression.md#regular-progression).

**Provisional boss interaction.** An assassin may be able to open a boss fight with a high-damage backstab. The opener gives the build an advantage for the [required boss fight](levels.md#encounter-bypasses).

**Terminology.** Assassination is a guaranteed lethal attack under the stealth rules. [Execution](progression.md#execution-and-replacement) is the separate action used to steal a power.
