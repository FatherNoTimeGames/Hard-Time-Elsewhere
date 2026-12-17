# Project status

- **Milestone** V1 prototype
- **Phase** 1 · [Cathedral art review](art-review.md), ready for the first tablet playtest
- **Next task** Swap in one floor texture and walk the [review route](art-review.md#first-pass) with a controller. Compare the two lighting presets and report stick feel, floor readability and frame pacing.

## Recent decisions

- **Confirmed** Start with a walkable [two-floor room](scope.md#current-phase) to review modular art before expanding movement or combat.
- **Confirmed** Use a controller first, with keyboard and mouse available. [Setup and controls](art-review.md#controls)
- **Provisional** Test Godot Mobile, separate visual meshes and collision, and shared materials so edits can be checked across the room. [Art workflow](art-review.md#replace-the-art)

## Open questions

- Does the walkthrough meet the [expansion criterion](scope.md#current-phase) on the tablet?
- Which enemy behaviors and positions will make the [execution test](scope.md#first-execution-graybox) useful? Final tuning, [stealth bypasses](levels.md#encounter-bypasses), [stolen slots](progression.md#stolen-power-progression), [death and return](premise.md#death-and-return) and [release scope](scope.md#provisional-10-target) remain open.

## Known issues

Godot 4.8 headless import, startup and [synthetic traversal](art-review.md#regression-check) pass. Tablet graphics, physical controls and mouse capture are unverified. The room has placeholder art and closed doors. Combat and touch controls are outside this phase.

## Consistency audit

**Last full audit** `2c5da39d4f69ea7aabd2831ca2b6a0b7136b2859`. The first playable milestone triggers the next [audit](README.md#maintenance).
