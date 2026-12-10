# Prototype and release targets

## Current phase

Design and documentation. The first playable sequence, engine setup, platforms, final control values, and release scope are open. Begin implementation when requested and after agreeing on the question the first prototype should answer.

## Provisional prototype candidates

| Candidate | One question | Smallest playable test | Evidence to expand |
| --- | --- | --- | --- |
| Execution under pressure | Does choosing an enemy's power create an interesting decision during a fast fight? | One graybox room, one basic gun, one active-power slot, and two enemies that grant different active powers. Test a full-health target, an empty slot, and a preset high-rank swap that resets the incoming power to Rank 1, with placeholder animation and menus. | Players choose different targets for understandable reasons, understand the rank loss, and resume combat with their plan in mind. Test cancellation before contact and the immediate area pulse. |
| Vertical combat and stealth | Can the same space support both a deliberate knife approach and a fast firefight? | One two-height room with a knife, a rifle, simple patrols, and placeholder XP drops. Give the player a high route, a close approach, and room to move after an alert. | Players can predict which attacks stay quiet, use height for more than one tactic, and recover from detection. Rifle players can collect enough XP without repeatedly retracing the room. |
| Level bleed | Does one playable crossing make two distinct themes feel connected? | One room in the outgoing theme, one blended hall, and one room in the incoming theme. Reuse room geometry and give the player one earlier power they can try across the crossing. | Players notice the shift with little or no explanation, recognize what changed, and still read routes and threats at combat speed. |

These are independent test targets. Choose one first, agree on what can be grayboxed, and use the findings to justify the next investment.

## Provisional 1.0 target

A complete solo-developed first-person roguelite built around fast combat, a viable knife route and ranged approaches, and loadouts that change when the player deliberately steals an enemy's capabilities. A complete run should have a clear beginning and end, distinct themed levels connected by playable transitions, and a hub whose purpose follows from the persistence rules. The character's changing reason for crossing should make sense through play and sparse presentation.

The release target includes [random mode](levels.md#random-mode) as a post-clear unlock. Account for mixed-theme room connections when designing the room library.

The [working level plan](levels.md#confirmed-structure) has four core levels and a provisional homeworld finale. The exact release content, enemy and weapon counts, remaining gear persistence rules, and narrative presentation are open. A simulated sound system and the earlier genre directions are deferred. Additional themes stay optional until the room, encounter, and transition workload is proven. Review playtest findings and costs before revising the release target.
