# Progression and execution

## Weapon roster

**Confirmed.** The regular arsenal is a fixed roster of weapons that unlock as the player progresses through the game. Each weapon has a distinct base function. The Doom reference is an arsenal whose weapons have different combat roles as soon as they become available.

**Confirmed.** Find new weapons at progression milestones, including handcrafted [mid-level transition areas](levels.md#mid-level-weapon-hallways) and boss rewards. Once found, a weapon is permanently available in the regular arsenal. See [weapon switching](combat.md#weapon-switching) for access during a run.

**Confirmed.** The player starts with a basic pistol issued by the corporation. The first weapon they find is a sacrificial dagger in the transition area after the first miniboss. It combines medieval and occult design, works as a regular melee weapon, and unlocks [execution](#execution-and-replacement) when acquired.

**Confirmed roster direction.** The sacrificial dagger fills the one-handed melee role and works with the [riot shield](combat.md#shield-compatibility). Its large two-handed form is a purchasable variant.

**Provisional.** Include one equipped spell that the player can change to another spell at the hub.

**Confirmed.** Weapon unlocks fit the theme of the level that awards them.

### Themed weapon plan

| Level | Base weapon unlocks | Equipment unlocks |
| --- | --- | --- |
| 1. Monastery | Sacrificial dagger after the miniboss and Lightning Bolt after the end boss | |
| 2. Sci-fi | Rifle | Grenades after the miniboss |
| 3. Cyberpunk | Shotgun | Jump boots after the end boss |
| 4. Biopunk | Bio grenade launcher, provisional | |
| Homeworld, provisional finale | Railgun | |

With the starting pistol, this is seven planned base weapons. [Usable equipment](combat.md#usable-equipment) sits outside the weapon wheel.

### Hub weapon variants

**Confirmed.** All variants are purchased in the hub. The rifle has a sniper rifle variant. The sacrificial dagger has a large two-handed melee variant that cannot be paired with the shield. The shotgun has a one-handed sawn-off variant.

**Open.** Decide whether variants share a wheel slot with their base weapon or get separate slots. The current plan gives seven regular slots if variants share slots, or ten if all three get their own. Placement within each level and how stolen weapons fit in the wheel also remain open.

### Lightning Bolt

**Confirmed.** Lightning Bolt is the spell unlocked by defeating the monastery's end-of-level boss.

**Provisional hub upgrades.** Chain Lightning lets the bolt jump to additional enemies. Stun on hit lets it briefly disable an enemy it strikes.

## Regular progression

**Confirmed.** Keep XP-driven upgrade choices during a run. Each regular weapon has its own in-run XP gauge. Using a weapon is how the player earns its upgrades, so switching weapons changes which one they are building up. Regular weapons and ordinary passives gain ranks through XP pickups and have more ranks than stolen powers. These upgrades mostly affect stats such as reload speed, damage, or shield strength. Favor enemy-dropped pickups over browsing equipment loot. This keeps the reward loop close to combat and movement.

**Provisional.** XP, ammo, and occasional health are candidates for enemy drops. Test a generous XP pickup range so rifle players can fight across differences in elevation without making a trip after every kill. Exact drop rules, rank counts, and upgrade pacing are open. Define how a pickup credits the weapon that earned it when the player switches before collecting it or uses multiple weapons against one enemy.

## Stolen power progression

**Confirmed.** Stealing begins with one chosen enemy. Enemy type determines the reward, which can be a weapon, an activatable ability, or a passive. Powers should do meaningfully different things. Rank 1 gives the base function. Each rank from 2 through 5 offers one pick from two or three choices that add, change, or improve that function. A dash might leave a damaging trail, recover cooldown for passing through targets, or gain a second charge.

**Provisional.** Ordinary kills earn stolen-power XP. The current model under discussion puts that XP on each occupied slot and starts it when the slot is first filled. One slot each for a stolen weapon, active ability, and passive is the leading proposal. A single active stolen reward total or a commitment for the whole run were also discussed. Slot XP and the replacement rule below let a player trade strength for a different function without losing all their investment.

**Provisional.** Give each rank a small set of choices compatible with earlier picks. Rank 1 plus four tiers of picks means eight to twelve authored upgrade options per power before any reuse. Assess that cost before expanding the roster.

## Execution and replacement

**Confirmed.** Acquiring the sacrificial dagger unlocks execution as a separate ability. It works regardless of which weapon is equipped. The sequence takes over one of the player's arms. A maw-like transformation is the provisional visual direction.

**Confirmed.** Use the single-target execution when the player wants a new power or has an empty slot. Activation pauses the game and shows what the target would grant, the resulting rank, and what equipped power would be replaced, if any. The player can confirm or cancel. If the outgoing power is above Rank 2, make the incoming power's upgrade picks after confirmation while the game is still paused. Otherwise the incoming power starts at Rank 1 and execution can proceed after confirmation.

| Outgoing power | Incoming rank | Picks before the animation |
| --- | --- | --- |
| Empty slot | 1 | 0 |
| Rank 1 or 2 | 1 | 0 |
| Rank 3 | 2 | 1 |
| Rank 4 | 3 | 2 |
| Rank 5 | 4 | 3 |

The swap costs one rank with a floor of Rank 1. Once the choices are made, resume into the execution animation. The animation lock is cancelable until contact. Contact commits the kill, replaces the prior power, and applies the incoming upgrades. Canceling before contact preserves the current power, its upgrades, and any execution charge. Target choice and confirmation are where the player decides what to take. Replacement follows automatically at contact.

**Provisional.** Keep preview and upgrades in one compact paused window. Test both a first steal and a Rank 5 swap during the same kind of busy fight. The player should be able to resume with their plan in mind. An execution charge or cooldown is a candidate limiter. Its source, availability, and target eligibility are open. Ordinary kills are currently intended to level the stolen powers.

## Activation on acquisition

**Confirmed.** Eligible active powers such as an area damage burst or stun can fire automatically once at execution contact, with their selected upgrades. Start with the full effect and leave the power ready for manual use. A movement power equips ready and moves the player only on manual input. Canceling before contact prevents the automatic effect.

The free activation can buy space during the finish animation and make a situational swap useful immediately. A free pulse followed by a manual cast is an acceptable payoff. If playtesting shows that the combination makes swapping the easy answer in too many fights, let the automatic cast start the normal cooldown.

## Persistent gear

**Confirmed.** Spend currency in the [hub](levels.md#hub) to unlock more substantial upgrades for regular weapons, including changes to how a weapon functions. All hub upgrades persist across runs. [Regular progression](#regular-progression) defines the XP choices made during a run.

**Open.** Decide how players earn currency, whether a purchased upgrade is always active or selected as part of a loadout, and which gear and ordinary passives carry between runs. Whether stolen powers and their slot progression reset after a run is also open. See [hub return](levels.md#hub) for when the player can leave a level.
