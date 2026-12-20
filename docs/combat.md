# Combat and stealth

## Confirmed combat direction

Retain deliberate Doom-like first-person action: responsive movement, impactful firearms and melee, readable enemy silhouettes, telegraphs, lines of fire and room geometry. Favor a manageable number of threats and deliberate decisions over hordes or twitch execution. Chunky low-poly enemies and pixel textures support combat readability. The player may shift dimensions and [switch learned powers](progression.md#permanent-powers) during fights. There is no XP/rank grind to support the combat loop.

Use height, cover and different approaches across the [interconnected geography](levels.md). Make rooms approachable from different angles and allow space to learn enemy patterns. Weapon variants change fighting style, while traversal choice belongs to shifting and powers.

## Weapon switching

**Confirmed retained direction.** Quick access to weapons in the current loadout during combat; changing the loadout itself is restricted to [designated map spots](progression.md#weapon-loadouts-and-variants). Earlier input proposal: weapon wheel, quick swap between last distinct weapons, next and previous weapon. Exact controller mapping and selection UI are **open**; prioritize controller readability and avoid conflating weapon selection with power cycling or world shifting.

## Shield compatibility

**Retained candidate.** One-handed dagger and compatible one-handed ranged weapons (including the pistol) can pair with a shield; a two-handed melee variant cannot. Whether to ship the shield, its initial availability and other equipment decisions are **open**; consult the [arsenal candidates](progression.md#arsenal).

## Detection and alert

**Retained design direction; details provisional for the pivot.** The existing stealth proposal uses sightlines, crouching, quiet lethal openings and local investigation after deaths; ordinary combat begins when quiet kills fail. Stealth should offer a different approach, not require ranks or damage upgrades. Evaluate these rules against on-demand shifting before committing implementation:

| Opening attack | Prior rule to revalidate |
| --- | --- |
| Crouched and lethal in one hit | Nearby enemies investigate the location; only detected players are engaged. |
| Standing and lethal in one hit | The room alerts. |
| Target survives the opening hit | Target can cry out; room alerts. |

Prior direct detection proposal: standing players detectable in all directions within range, crouching narrows direct vision to a forward cone (about 90° as an initial test value). Investigations use a separate all-direction death detector. A dedicated sound/footstep system remains **deferred**. Detection ranges, line-of-sight blocking and how alert state follows shifting are **open**. Room-wide alert needs rethinking for interconnected spaces.

## Assassination versus finisher

**Retained stealth candidate.** A guaranteed lethal attack may show an Assassinate cue, factoring in predictable backstab damage, not random critical hits. Backstabs reward positioning regardless of stance. This is distinct from the [manual dagger finisher](progression.md#manual-finisher-and-absorption), which is now a low-health action used for power absorption and repeat eligible takedowns. No stealth or assassination implementation yet; exact rules and boss interactions remain open.

## Controls and combat feedback

**Confirmed development direction.** Controller first with keyboard and mouse alternatives; keep the Godot project modular, tablet-friendly, and frequently tuned values exposed in the Inspector. Shifting and power selection must stay accessible during combat without station visits. Do not repurpose review-only controls permanently before designing the combat input map. Use clear contextual prompts rather than modal pauses for ordinary absorption; the [first absorption tutorial](progression.md#first-absorption-tutorial) is the sole teaching freeze and automatic cast. Enemy signature abilities serve combat and cannot activate the player's [power-specific environmental interactions](progression.md#permanent-powers). Exact bindings, power activation and movement options await prototype design. Current controls are only the [walkthrough controls](art-review.md#controls).
