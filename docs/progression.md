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

**Open.** Decide whether variants share a wheel slot with their base weapon or get separate slots. The current plan gives seven regular slots if variants share slots, or ten if all three get their own. The award placement of weapons within each level also remains open.

### Lightning Bolt

**Confirmed.** Lightning Bolt is the spell unlocked by defeating the monastery's end-of-level boss.

**Provisional hub upgrades.** Chain Lightning lets the bolt jump to additional enemies. Stun on hit lets it briefly disable an enemy it strikes.

## Regular progression

**Confirmed.** Keep XP-driven upgrade choices during a run. Each regular weapon has its own in-run XP gauge. Using a weapon is how the player earns its upgrades, so switching weapons changes which one they are building up. Regular weapons and ordinary passives gain ranks through XP pickups and have more ranks than stolen powers. Most ranks improve performance stats. At a few weapon XP milestones, offer choices that change how the weapon plays. A shotgun milestone could reload one shell when the player makes a close-range kill. Hub variants define the weapon's starting role, while these milestones develop the weapon during the current run. Favor enemy-dropped pickups over browsing equipment loot. This keeps the reward loop close to combat and movement.

**Provisional.** XP, ammo, and occasional health are candidates for enemy drops. Test a generous XP pickup range so rifle players can fight across differences in elevation without making a trip after every kill. Exact drop rules, rank counts, and upgrade pacing are open. Define how a pickup credits the weapon that earned it when the player switches before collecting it or uses multiple weapons against one enemy.

## Stolen power progression

**Confirmed.** Stealing begins with one chosen enemy. Enemy type determines the reward, which is an active ability or a passive. Each stolen power gives its full signature function from Rank 1. Stolen passives should change a combat rule the player can use. For example, a passive could make shots ricochet off armored enemies.

**Confirmed.** Ranks 2 through 5 improve the existing effect through performance stats such as damage, cooldown, or duration. Each rank's improvements apply automatically. This keeps the enemy's signature effect easy to evaluate in combat while preserving the tradeoff between rank and function on replacement.

**Provisional.** Ordinary kills earn stolen-power XP. The current model puts XP on each occupied slot and starts it when the slot is first filled. One slot for an active and one for a passive is the leading proposal. Slot count and XP attribution remain open.

## Execution and replacement

**Confirmed.** Acquiring the sacrificial dagger unlocks execution as a separate ability. It works regardless of which weapon is equipped. The sequence takes over one of the player's arms. A maw-like transformation is the provisional visual direction.

**Confirmed.** A regular enemy with a power to steal is eligible for execution at full health. Use the single-target execution when the player wants a new power or has an empty slot. Full-health eligibility supports taking a useful power as an emergency move. Activation pauses the game and shows what the target would grant, the resulting rank, and what equipped power would be replaced, if any. The player can confirm or cancel. Confirmation resumes play and starts the execution animation.

**Confirmed for the first execution test.** A newly stolen power starts at Rank 1, including when it replaces an upgraded power. This makes an emergency swap a meaningful sacrifice.

The animation lock is cancelable until contact. Contact commits the kill and equips the new power with the stat improvements from its resulting rank. Canceling before contact preserves the current power, its upgrades, and execution readiness. Target choice and confirmation are where the player decides what to take. Replacement follows automatically at contact.

**Confirmed.** Execution has a long time-based cooldown that starts on contact. It counts down during active play, including between encounters. About five minutes is the provisional starting value for testing.

**Provisional.** Keep the reward, resulting rank, and confirmation in one compact paused window. Test both a first steal and a Rank 5 swap during the same kind of busy fight. The player should be able to resume with their plan in mind. If the Rank 1 reset discourages deliberate swaps, test a one-rank drop with a floor of Rank 1 as the comparison. Execution rules for bosses and minibosses are open. Ordinary kills are currently intended to level the stolen powers.

## Activation on acquisition

**Confirmed.** Eligible active powers such as an area damage burst or stun can fire automatically once at execution contact, with the stats of their resulting rank. Start with the full effect and leave the power ready for manual use. A movement power equips ready and moves the player only on manual input. Canceling before contact prevents the automatic effect.

The free activation can buy space during the finish animation and make a situational swap useful immediately. A free pulse followed by a manual cast is an acceptable payoff. If playtesting shows that the combination makes swapping the easy answer in too many fights, let the automatic cast start the normal cooldown.

## Persistent gear

**Confirmed.** Spend currency in the [hub](levels.md#hub) to unlock more substantial upgrades for regular weapons, including changes to how a weapon functions. All hub upgrades persist across runs. [Regular progression](#regular-progression) defines the XP choices made during a run.

**Open.** Decide how players earn currency, whether a purchased upgrade is always active or selected as part of a loadout, and which gear and ordinary passives carry between runs. Whether stolen powers and their slot progression reset after a run is also open. See [hub return](levels.md#hub) for when the player can leave a level.
