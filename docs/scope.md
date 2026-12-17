# Prototype and release targets

## Current phase

**Confirmed.** V1 prototype, Phase 1. Use the [cathedral art review](art-review.md) to test the [two-level arena](#first-execution-graybox) at player height before committing to more art.

**Question.** Can the player judge scale, texture repetition and lighting comfortably from both floors on the tablet?

**Provisional expansion criterion.** With one real floor texture installed, complete the aisle and both stairs using only a controller. Compare the same surface under both light presets and inspect it from the gallery. Discuss stick feel, visibility and tablet performance before expanding movement. Keep combat, powers, enemies, the hub and final art deferred for this pass.

## Provisional prototype candidates

| Candidate | One question | Smallest playable test | Evidence to expand |
| --- | --- | --- | --- |
| [Execution under pressure](#first-execution-graybox) | Does choosing an enemy's power create an interesting decision during a fast fight? | One graybox room, one basic gun, one active-power slot, and a group of three with two distinct active powers. Test a full-health target, an empty slot, and a preset high-rank swap that resets the incoming power to Rank 1, with placeholder animation and menus. | Players choose different targets for understandable reasons, understand the rank loss, and resume combat with their plan in mind. Test cancellation before contact and the immediate area pulse. |
| Vertical combat and stealth | Can the same space support both a deliberate knife approach and a fast firefight? | One two-height room with a knife, a rifle, simple patrols, and placeholder XP drops. Give the player a high route, a close approach, and room to move after an alert. | Players can predict which attacks stay quiet, use height for more than one tactic, and recover from detection. Rifle players can collect enough XP without repeatedly retracing the room. |
| Level bleed | Does one playable crossing make two distinct themes feel connected? | One room in the outgoing theme, one blended hall, and one room in the incoming theme. Reuse room geometry and give the player one earlier power they can try across the crossing. | Players notice the shift with little or no explanation, recognize what changed, and still read routes and threats at combat speed. |

Use findings from each test to decide where to expand.

## First execution graybox

**Confirmed layout.** One room with an open ground floor and a second-floor balcony overlooking it. The entrance and exit are on opposite sides of the ground floor. A stairwell near each door connects to the balcony.

**Confirmed powers.**

- **Dash.** Move in the player's look direction. While airborne, the direction includes looking up or down. For the first test, use the horizontal look direction while grounded.
- **Area pulse.** Damage, knock back, and stun nearby enemies. Test the immediate cast on acquisition using the [existing acquisition rule](progression.md#activation-on-acquisition).
  - **Rank 1 timing.** The stun ends before the execution animation finishes. Displacement and knockback recovery should still give the player time to move away after regaining control.
  - **Higher-rank timing.** The longer stun should give the player time for weapon attacks before needing to reposition.
  - **Starting tuning target.** Use a group of three enemies, counting the execution target. Aim for about one quarter of each affected enemy's maximum health in damage. Treat this as a balance target for the test enemies.

**Open.** Decide which enemy behaviors make the two powers worth choosing between. Tune pulse damage, knockback recovery, and stun duration in the arena.

## Provisional 1.0 target

A complete solo-developed first-person roguelite built around fast combat, a viable knife route and ranged approaches, and loadouts that change when the player deliberately steals an enemy's capabilities. A complete run should have a clear beginning and end, distinct themed levels connected by playable transitions, and a hub whose purpose follows from the persistence rules. The character's changing reason for crossing should make sense through play and sparse presentation.

The release target includes [random mode](levels.md#random-mode) as a post-clear unlock. Account for mixed-theme room connections when designing the room library.

The [working level plan](levels.md#confirmed-structure) has four core levels and a provisional homeworld finale. The exact release content, enemy and weapon counts, remaining gear persistence rules, and narrative presentation are open. A simulated sound system and the earlier genre directions are deferred. Additional themes stay optional until the room, encounter, and transition workload is proven. Review playtest findings and costs before revising the release target.
