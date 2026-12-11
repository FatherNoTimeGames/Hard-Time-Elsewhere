# Project status

- **Phase** Design and documentation
- **Milestone** Initial design baseline
- **Next task** Choose enemy behaviors and positions for the three-enemy execution test. [First execution graybox](scope.md#first-execution-graybox)

## Recent decisions

- Chose a two-floor arena with an open floor, an overlooking balcony, and stairs at both ends. The graybox tests a look-directed dash and an area pulse that damages, knocks back, and stuns. [First execution graybox](scope.md#first-execution-graybox)

- Confirmed **Hard Time Elsewhere** as the working title of the surreal FPS roguelite. [Overview](../README.md) · [Early concepts and names](concept-history.md)
- Confirmed permanent weapon pickups in mid-level transition areas, including when a miniboss is bypassed. Unlocked weapons are available through the wheel and have separate in-run XP gauges. [Weapon roster](progression.md#weapon-roster) · [Weapon switching](combat.md#weapon-switching)
- Confirmed that hub upgrades persist and that returning to the hub ends the run. The hub lets players start a fresh run at a selected level via its post-boss entry. Enemies start at baseline power and grow stronger as rooms or encounters are cleared. [Persistent gear](progression.md#persistent-gear) · [Hub](levels.md#hub) · [Run scaling](levels.md#run-scaling)
- Chose a basic pistol as the starting weapon and an occult sacrificial dagger as the first pickup. The dagger unlocks execution for use with any equipped weapon. [Weapon roster](progression.md#weapon-roster) · [Execution](progression.md#execution-and-replacement)
- Chose Lightning Bolt as the monastery boss reward. Chain Lightning and stun on hit are proposed hub upgrades. [Lightning Bolt](progression.md#lightning-bolt)
- Chose the dagger as the shield-compatible melee weapon. The starter riot shield is provisional. Grenades and jump boots are confirmed outside the weapon wheel. [Shield and usable equipment](combat.md#shield-compatibility)
- Established the corporate work-release salvager and the direction for the story reveal. [Premise](premise.md)
- Set the companion drone's voice as friendly and precise, with GLaDOS as a tonal reference. It uses company policy to rewrite what just happened. Menu projection is provisional. [Companion drone](premise.md#companion-drone)
- Refined the hub into an open-looking observatory deck, with worn industrial machinery and ceremonially operated equipment. [Hub visual direction](levels.md#hub-visual-direction) · [Hub stations](levels.md#hub-stations)
- Chose a parallax surface distortion for the cathedral's first art test. [Opening level concept](levels.md#opening-level-concept)
- Set the core level order and placed grenade, jump-boot, and railgun unlocks. The rifle, dagger, and shotgun get hub-purchased variants. [Themed weapon plan](progression.md#themed-weapon-plan)
- Confirmed that enemy damage, encounter makeup, and health scale during a run, with health growing more conservatively. Every clear advances scaling by one step, including bosses and minibosses. Clear-count thresholds change which enemy types can appear. [Run scaling](levels.md#run-scaling)
- Confirmed that clearing every level unlocks random mode, with themes changing room by room. [Random mode](levels.md#random-mode)
- Defined sightline stealth, assassination, and the consequences of a failed one-shot. [Combat and stealth](combat.md)
- Chose function-changing milestones for weapon XP and signature effects with automatic stat ranks for stolen actives and passives. Regular enemies are eligible for execution at full health. For the first test, a replacement power starts at Rank 1. Execution recharges over time after contact. The first tuning value is about five minutes. [Progression and execution](progression.md)

## Open questions

- Stealth bypasses are provisional for regular encounters and minibosses. Level bosses must be defeated. [Encounter bypasses](levels.md#encounter-bypasses)
- Omitting the dedicated weapon room after its weapon is unlocked is provisional. [Mid-level weapon hallways](levels.md#mid-level-weapon-hallways)
- Other gear and passive persistence, weapon XP attribution on pickup, and the details of returning to the hub are open. [Progression](progression.md) · [Hub](levels.md#hub)
- Explain how the salvager returns after dying. [Death and return](premise.md#death-and-return)
- Stolen-slot count and XP details, execution eligibility for bosses and minibosses, and first-pass combat values need decisions or tests. [Progression](progression.md) · [Combat](combat.md)
- Variant slot behavior, the prototype sequence, and the 1.0 content boundary are open. [Hub weapon variants](progression.md#hub-weapon-variants) · [Scope](scope.md)

## Known issues

The design has no playable build or playtest evidence yet. The execution confirmation pause under pressure, the double cast on acquisition, and corpse investigations across floors are identified playtest risks. See the owning pages for the proposed checks.

## Consistency audit

**Last full audit** `2c5da39d4f69ea7aabd2831ca2b6a0b7136b2859`

**Scope** All nine Markdown pages, decision status and ownership, internal links, and repository dependencies.

The design baseline has no build or runtime dependencies. Count later commits from the audited commit using the [audit procedure](README.md#maintenance).
