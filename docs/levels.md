# Interconnected world and dimension shifting

## Confirmed structure

One authored, interconnected area ascends through the same underlying geography in three versions: **medieval, cyberpunk, and biopunk/demonic**. Each version offers distinct navigable routes, while sharing recognizable spatial relationships, elevation, sightlines and one central landmark. The identity of that landmark is **open**; the existing cathedral is reusable space, not a commitment that it is the landmark or the whole setting.

Between deliberate fights, prioritize the exploration of King's Field and Queen's Domain: finding shortcuts, side passages, optional destinations and seeing familiar places from new angles. Use authored vertical connections and memorable reference points, not a succession of unrelated themed stages. The player should build one mental map with variations rather than memorize three unrelated maps.

Keep the existing cathedral work where it fits. Reuse dimensions, collision footprints and modular pieces wherever appropriate; design meaningful route differences before producing three complete art sets. A balcony can change combat sightlines and provide a route to a lower familiar place.

## Shift cycle and blending

**Previous confirmed baseline, under review:** Shifting is a player action that can be invoked anywhere after its first unlock, including combat; no automatic timer or requirement to visit a station. **Confirmed destination access:** Unlock dimensions in the original order, but choose a different unlocked destination directly whenever travel is available.

| Progression state | Available destinations |
| --- | --- |
| Start, before unlock | Medieval only; no shift |
| First shift unlock in the opening | Medieval and Cyberpunk |
| Second shift unlock later in the ascent | Medieval, Cyberpunk and Biopunk |

The first unlock introduces cyberpunk; the second grants access to biopunk. No forced intermediate shifts: direct choice supports non-linear exploration and avoids inflating the proposed ending counter. The fixed sequential destination cycle is superseded. These are traversal capability unlocks, not ranks or XP. The exact location, fiction and pacing of the second unlock are open.

At lower elevations the versions are predominantly distinct: the pieces of a local area largely start in the same version. **Provisional presentation:** introduce substantial three-way blending after biopunk is unlocked; any earlier two-way blending or non-traversable hints of biopunk need separate design approval and must not make biopunk travel available early. As the player ascends, pieces originating in different versions coexist. Preserve the principle that changes advance **each piece from its own current version**, not homogenize the world. Exact mapping of a chosen destination to local piece variants is open; a phase offset relative to the chamber's current theme is a proposed implementation.

For example, a landing starts with medieval flooring, cyberpunk railing and biopunk doorway. Under the proposed one-step offset, selecting the next destination would change these to cyberpunk flooring, biopunk railing and medieval doorway respectively. A direct two-step choice could instead advance twice in a single transfer. This is a candidate, not a fixed travel order. Frequency and initial placement of mixed regions are authored progression, not a timed cycle.

**Design rationale.** The player's mental map persists even as routes change, and the mixed areas add new route combinations without introducing another control or randomizing the map. Clear silhouettes, consistent placement and immediately legible changes in traversability matter more than spectacle.

**Previous shift-safety rule (reassess for chamber/respawn travel).** If a requested shift would embed the player's collision body in solid destination geometry, reject the shift without advancing any piece, moving the player, or disabling collision. Give immediate in-world feedback, preferably a short drone warning (see [companion drone](premise.md#presentation-and-companion-drone)). If geometry does not overlap the player but supporting ground disappears, allow the shift and let the player fall naturally; this can create intentional routes. Fall damage, lethal drops, enemy-body overlap and exact feedback/repeat suppression are open; test collision checks and authored routes to avoid unintended clipping or softlocks. [Dimension-specific encounter behavior](combat.md#dimension-specific-encounters) defines the general enemy rule, including comparable encounters and enemies returning toward their home positions when absent. Attacks in flight and encounter activation in blended areas remain open. Permanent changes follow [environmental persistence](#environmental-persistence).

## Chambers and respawn

**Confirmed (December 21).** Most designated in-world shifting chambers occupy matching geographical locations across the three themes, supporting recognition and route planning. Their appearances can differ: medieval gothic enclosure, cyberpunk corporate processing booth and biopunk organic pod. **Confirmed placement:** author chambers at purposeful locations, normally major route intersections, natural exploration breakpoints and places where shifting is required. Aim for moderate frequency rather than regular spacing or rarity for its own sake. A chamber's presence should itself suggest a reason to investigate shifting nearby; avoid unnecessary return trips under the [backtracking guideline](#backtracking-and-shortcuts). Exact spacing is a level-design/playtest decision. The [cloning premise](premise.md#story-and-death) explains the shared transition, with the revelation delayed.

**Provisional change to travel:** Replace free on-demand shifting with chamber-based voluntary travel and an optional other-dimension respawn after death. Whether chambers are the exclusive voluntary travel method remains to be explicitly confirmed. **Confirmed chamber combat rule (December 21):** allow chamber use while in combat if the player physically reaches it; no nearby-enemy-clear requirement. Do not place chambers inside boss or miniboss arenas. Be mindful of potential exploitation, including repeated disengagement for free damage, unintended boss bypass/reset and resource duplication; evaluate placement and encounter boundaries in playtests. Exact interaction, arrival safety and blended-piece behavior remain open.

**Confirmed respawn location.** If the player chooses to respawn rather than reload, awaken at the counterpart of the last discovered shifting chamber in the destination reality. This provides an authored safe anchor and prevents respawn from transporting the player ahead of explored geography. Rules before the first chamber is discovered and for rare non-matching chambers remain open.

**Confirmed destination selection.** At a voluntary shift or death-menu respawn, choose a different unlocked dimension directly. Respawn is never same-theme: checkpoint/earlier save reload provide the alternatives to shifting after death. Before any alternate dimension is unlocked, respawn is unavailable. The old sequential cycle is superseded. Exact UI labels, blended-theme reference and destination mapping remain open.

**Confirmed:** Enemy encounters persist across voluntary shifts and death-respawns; no automatic enemy repopulation when revisiting a region or returning to a dimension. See [encounter persistence](combat.md#dimension-specific-encounters). A return to a theme may still represent a distinct parallel reality (provisional lore), without requiring a gameplay reset. Permanent environmental changes follow the rule below. Prevent resource farming and progression traps. Reloads follow [checkpoint rules](progression.md#checkpoints-and-death).

## Environmental persistence

**Confirmed (December 21).** Permanent changes persist independently for each dimension across revisits, voluntary shifts and other-dimension death-respawns. Destroyed walls stay destroyed, unlocked doors and shortcuts stay unlocked, permanently activated mechanisms stay activated, and collected items do not reappear in that version. Changes to one version do not automatically change its counterparts. Reloading a checkpoint or earlier save restores the recorded world state rather than retaining later changes. The purpose is to make exploration and clearing routes lasting accomplishments, not repeatable chores or resource farms. See [enemy persistence](combat.md#dimension-specific-encounters) and [checkpoints and death](progression.md#checkpoints-and-death).

For example, a medieval wall destroyed by pulse remains destroyed when the player returns to medieval; the intact cyberpunk counterpart is unaffected. **Open implementation details:** stable identity for objects within blended pieces, transient physics/door motion and temporary mechanism state, and whether an authored cross-dimension interaction ever explicitly changes another version. No automatic cross-version reset.

## Routes and progression

**Confirmed.** The main climb must be completable using dimension shifts alone (normal movement/combat included; no stolen power or weapon variant is a traversal requirement). Optional routes and shortcuts may use a [learned power](progression.md#permanent-powers) alone or combine it with shifting. **Confirmed narrow exception:** a later [power gauntlet](progression.md#arsenal) opens rare reinforced walls that pulse cannot break. Make these largely optional; no mandatory gauntlet gate is approved, and the main-climb rule remains in force. A player who kills rather than finishes an enemy can still make progress and gain that power from another eligible enemy later.

Use distinct blockers and alternate paths that make the route change understandable. Design side routes to reconnect to known spaces or offer useful rewards; reserve final decisions on rewards and exact route layouts. Designate weapon-only [loadout locations](progression.md#weapon-loadouts-and-variants) in the map; they do not restrict shifting or power access.

**Confirmed onboarding exception.** The first learned power (area pulse) is required once before shifting is available to open the route to the subsequent spell weapon and shift unlock. After this introductory gate, the main climb does not require powers. Preserve optional power-assisted routes and no mandatory weapon-variant traversal gates thereafter (rare optional gauntlet barriers are the exception).

## Backtracking and shortcuts

**Confirmed design rule (December 21).** Backtracking must serve a purpose and not become excessive. Plan each region's required revisits: the first should offer a meaningful new route, discovery or progression opportunity; a second backtrack should have an obvious reason, and requiring further trips through previously explored space is discouraged unless the reason is especially clear. This is an authored pacing guideline, not a limit on voluntary exploration. Prefer short reconnections, unlocked shortcuts and newly accessible routes over long mandatory retraces. The three dimension variants already provide substantial reasons to explore a familiar location; do not pad this with repeated fights. Cleared encounters stay cleared under the [enemy persistence rule](combat.md#dimension-specific-encounters).

**Design check (proposed):** for each required return, identify what changed, why the player knows to return, and how much familiar traversal remains. Test whether the return feels like a reward or discovery rather than a commute. Optional exploration is not subject to a fixed count.

## Opening progression

**Confirmed direction.** Begin slowly, in the medieval version, with time to explore, recognize routes and learn combat. Begin unarmed; find a crossbow as the first weapon unlock after approximately two weak encounters, then acquire the sacrificial dagger as the off-hand melee weapon. Introduce its finisher and first power before introducing a subsequent ammo-free spell weapon pickup and only then unlock dimension shifting. The first pulse-based traversal lesson must be independent of shifting; introduce combinations later, after the player understands both.

**Opening sequence** (tutorial and progression dependency confirmed; specific layout, encounter placements and spell mechanics provisional):

1. Start with fists in a small explorable area; after approximately two weak encounters, discover the medieval crossbow and plausible bolt supplies. Use the [two introductory enemy roles](combat.md#introductory-enemy-roles) before the dagger, with a larger area reusing those types plus a miniboss. After passing that encounter, collect the sacrificial dagger. Exact enemy role timing relative to the crossbow is open; avoid requiring ranged combat before the crossbow.
2. Teach the [first absorption and area pulse](progression.md#first-absorption-tutorial) in an isolated encounter with a separate third enemy type. The enemy demonstrates the pulse; the player manually triggers the prompted finisher after it reaches low health. The resulting automatic pulse reveals a small nearby reward alcove (a [medieval health pickup](progression.md#inventory-and-recovery-items) is proposed). The next enemy room contains three weak enemies, a deliberate opportunity to manually use the newly learned pulse in combat. Continue with a comparable amount of exploration and combat to practice the new tool.
3. Reach a second, visibly destructible wall. Manually using pulse to break this wall in medieval is required for progression; it opens the route to the next acquired weapon (the spell), then shortly afterward to the dimension-shift unlock. The tutorial's automatic wall reveal and this later manual gate are separate. Ensure the tutorial power cannot be permanently missed or the player softlocked; see [first absorption tutorial](progression.md#first-absorption-tutorial).
4. Almost immediately use the first unlock to shift to cyberpunk (only medieval/cyberpunk are available at this stage) to reveal a route unavailable in medieval. The counterpart of the previously destroyed wall is intact/closed; a different wall is absent, opening another path. Either backtrack to a previously noticed blockage or take the new route back into a familiar area where another route unlocks. This example teaches that shifting changes geography rather than merely changing appearance. Later in the ascent, a distinct second unlock grants biopunk access and expands the available destination choices as described in [shift cycle and blending](#shift-cycle-and-blending); the second unlock is not part of the opening tutorial.

The initial cyberpunk exploration and meaningful return to medieval are included in the [opening vertical slice](scope.md#opening-vertical-slice), whose content requirements are defined there.

**Open.** Exact topology, which wall/route leads back, whether the miniboss must be defeated or may be bypassed, how to avoid trapping the player when the old wall closes, and exact safe return path. The destroyed medieval wall remains destroyed under [environmental persistence](#environmental-persistence). Prefer a short meaningful reconnection to a known space over a long forced retrace. The player should not need to memorize unmarked walls. Prototype wall persistence and blocked-space handling before expanding.

**Open.** Central landmark, how the architecture changes with elevation, exact ascent finale, encounter bypasses/boss requirements, exact shortcut placement. Permanent world changes follow [environmental persistence](#environmental-persistence); verify this behavior in the prototype. Hub, level select, procedural rooms, randomized run structure and clear-count scaling are not current requirements; see [archive](concept-history.md#december-2026-pivot-archive).

## Visual direction

Keep gothic-industrial weight, chunky low-poly forms and pixel textures. The biopunk dimension is also demonic, with organic and occult forms; use purple and blue alongside red and bone tones rather than a red/bone-only palette. See [origin of shifting](premise.md#confirmed-direction). A medieval stone arch might become a steel service arch or a ribbed organic structure, preserving the outline and its relationship to neighboring spaces. Treat decoration and changes that affect collision separately. Use the [reference library](environment-references.md) as a study source, not a fixed asset list. The previous masked parallax experiment is a deferred art idea, not an active requirement.

See the [proposed cathedral prototype](scope.md#cathedral-shift-prototype) before expanding the world.
