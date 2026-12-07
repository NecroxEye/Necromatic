# Master Battle Arts — Epic Fight Addon

# 1. Project overview and technical requirements

Create a complete Minecraft addon called **Master Battle Arts** for Epic Fight.

The addon introduces weapon-specific combat abilities, cinematic ultimate attacks, custom animations, visual effects and a separate skill tree integrated into Epic Fight Skill Tree.

The objective is to create polished, anime-inspired combat abilities that feel like genuine Epic Fight abilities rather than ordinary Minecraft attacks with particle effects.

## Required environment

- Minecraft 1.21.1.
- NeoForge.
- Java 21.
- Epic Fight 21.17.3.1.
- Epic Fight Skill Tree 21.3.3.
- Compatibility with:
  - Weapons of Miracles.
  - Dual Greatswords.
  - P1nero's Epic Bow.
  - Rapier for Epic Fight.
  - Fantasy Weapons.
- Optionally use SLM: Epic Fight and SL Library for animation hooks, skill events and visual effects.
- Other animation libraries, such as GeckoLib or Player Animator, may be used if technically necessary and compatible.
- Do not introduce new weapons, armor or equipment tiers.
- Use Epic Fight's existing weapon capability system to detect weapon categories.
- All abilities must work on dedicated multiplayer servers.

Before implementation, inspect the actual dependency JARs, source code and APIs. Do not invent method names, assume compatibility or rely on undocumented behavior without verification.

## 1.1 Ability slot system — extremely important

Every weapon category has three independently activated ability slots:

1. Ability 1.
2. Ability 2.
3. Ultimate.

The two slots labelled "Passive 1" and "Passive 2" in the ability descriptions are **manually activated abilities**, not automatic passive effects.

The player must press the corresponding keybind to activate them.

Each slot must have its own configurable keybind. Do not combine the three slots into one keybind.

Some abilities require a follow-up action after activation. For example, an ability may need the player to land a hit, perform a heavy attack or successfully parry. In these situations:

- Pressing the ability key activates or arms the ability.
- The player must complete the specified follow-up action within its activation window.
- The ability executes its effects only when the required condition is fulfilled.
- If the required action is not completed before the window expires, follow the ability's specified cancellation rules.

Do not turn manually activated abilities into automatic effects.

## 1.2 Weapon compatibility

Weapon-specific abilities must only be available and usable with their compatible weapon category.

Examples:

- Crescent Slash must require a compatible sword.
- Gravity Amplificater must require a compatible greatsword.
- Phantom Arrow must require a compatible bow.
- Soaring Draw must require a compatible Uchigatana, Katana or Tachi.

Use Epic Fight's weapon capability and weapon category detection wherever possible.

Fantasy Weapons compatibility must be implemented through verified weapon-category compatibility, not simply by checking item names.

General abilities, Flash Step and Momentum, are independent of weapon category and can be used with any equipped weapon.

If a weapon is incompatible, its abilities must not be executable or equippable in the relevant weapon-specific slots.

---

# 2. General abilities

These abilities are available regardless of the equipped weapon.

## Flash Step — Active mobility ability

**Activation:** Manually activated through its assigned keybind.

- Unlock cost: 4 AP.
- Stamina cost: 20%.
- Cooldown: 5 seconds.
- Maximum teleportation distance: 6 blocks.

### Movement behavior

- Holding movement keys determines the teleportation direction relative to the camera.
- Supports diagonal movement and custom movement keybinds.
- Without movement input, follows the player's camera direction, including vertical pitch.
- If the player looks at nearby ground, teleport to the closest valid position on that ground.
- Automatically shorten teleportation distance when encountering obstacles.
- Cannot teleport through solid blocks.
- Must never teleport the player into an invalid or unsafe location.

### Animation and visual effects

- Leave exactly one white player afterimage at the original position.
- Use Epic Fight's native dodge afterimage effect.
- The afterimage must remain at the original position rather than following the player.
- The teleportation and afterimage must be synchronized.

### Restrictions

- No damage.
- No invulnerability.
- No additional combat bonuses.

## Momentum — Active utility ability

**Activation:** Manually activated through its assigned keybind.

- Unlock cost: 3 AP.
- Stamina cost: 20%.
- Cooldown: 20 seconds.

### Effects

- Grants Speed I for 10 seconds.
- Grants Haste I for 10 seconds.

### Restrictions

- No additional health.
- No healing.
- No damage bonuses.
- No permanent attribute modifications.

---

# 3. Sword / Dual Swords

All abilities in this category must require a compatible sword.

## Ability 1 — Crescent Slash

**Concept:** Enhance a sword attack with a forward-travelling blue crescent-shaped energy slash.

### Activation and execution

- The player manually activates Crescent Slash using Ability 1.
- The ability prepares the next eligible sword attack.
- When the player performs that attack, a blue crescent-shaped energy slash is released in the direction of the attack.
- The crescent must travel forward rather than simply appearing around the player.
- It must follow the actual direction of the sword attack.

### Projectile behavior

- Maximum travel distance: 10 blocks.
- The crescent can damage multiple mobs along its trajectory.
- The visual projectile and its damage hitbox must follow the same trajectory.
- The projectile must disappear when its maximum distance is reached or when its configured lifetime expires.

### Animation and visual effects

- Use a custom crescent-shaped blue energy effect.
- Do not substitute ordinary Minecraft sweeping particles.
- Synchronize the crescent's release with the sword's attack animation.
- The projectile should visually resemble an energy slash released from the weapon.

### Combat values

- Maximum damage: 200% of base weapon damage.
- Internal cooldown: 12 seconds.
- Stamina cost: 25% when triggered.

The ability must not apply the damage multiple times simply because the projectile has multiple visual segments.

## Ability 2 — Perfect Counter

**Concept:** Enhance Epic Fight's existing perfect parry mechanic.

### Activation and execution

- The player manually activates Perfect Counter using Ability 2.
- The ability must interact with Epic Fight's existing parry system.
- Its counter effect only executes following a successful, correctly timed perfect parry.
- An ordinary block or unsuccessful parry must not trigger the counter effect.

### Combat behavior

Against players:

- Blocks 75% of the incoming damage.
- Supports chaining for weapons with a fast hit rate.
- Chain opportunity window: 0.7 seconds.

Against bosses:

- Blocks 50% of the incoming attack.

### Animation and visual effects

- Play a unique defensive counter animation.
- Provide distinct visual feedback when the perfect parry succeeds.
- Synchronize the counter effect with the actual parry event.

### Restrictions

- Internal cooldown: 12 seconds.
- Stamina cost: 25%.
- Cannot recursively reflect another counter.
- Must not create an infinite counter or parry loop.

## Ultimate — Blade Dance

**Concept:** A multi-stage anime-inspired sword ultimate involving the attacker and a selected target.

### Unlock requirements

- Unlock cost: 14 AP.
- Requires both Sword abilities to be unlocked.
- Stamina cost: 70%.
- Minimum cooldown: 15 minutes.

### Activation and target acquisition

1. The player activates Blade Dance.
2. Activation opens a 5-second opportunity window.
3. During this window, the player must either successfully hit the intended target or successfully parry/block one attack from that target.
4. The ultimate only begins if one of these conditions is fulfilled.
5. If the 5-second window expires without a successful hit or parry/block, cancel the ultimate without playing the cinematic animation.

### Animation sequence

Once the required condition is fulfilled:

- Select the valid target involved in the successful hit or parry.
- Both the attacker and target are moved approximately 2 blocks into the air.
- Begin a sequence of rapid, spinning sword attacks.
- The attacker performs three distinct animated attack stages.
- Each stage must transition smoothly into the next.
- The animation must include blue and white spectral sword trails.
- Fading player afterimages must appear during the sequence.
- Both characters must remain synchronized with the animation.

### Damage and protection

- Maximum combined damage: 400% of base weapon damage.
- The attacker and selected target must be protected from unrelated damage and uncontrolled movement during the cinematic sequence.
- Other players and mobs must not be globally frozen or made invulnerable.
- Damage from unrelated sources must not interrupt the scripted animation.

### Visual requirements

- Blue and white spectral sword trails.
- Fading afterimages.
- Smooth animation transitions.
- High-quality effects without unnecessary performance impact.

The ultimate must use genuine animation sequences and synchronized gameplay events, not simply three ordinary attacks played consecutively.

---

# 4. Greatsword / Dual Greatswords

All abilities in this category must require a compatible greatsword or dual-greatsword weapon.

## Ability 1 — Colossus

**Concept:** A heavy-weapon ability that provides temporary resistance to ordinary stagger and redirects nearby enemy attention toward the user.

### Activation and execution

- The player manually activates Colossus using Ability 1.
- The effect is triggered through a successful heavy attack.
- The heavy attack must be registered by Epic Fight before the ability's effects are applied.

### Animation

- Duration: 1 second.
- Play a powerful, heavy-weapon animation appropriate for a greatsword.
- The animation should communicate weight and impact.

### Resistance

- Resistance duration: 12 seconds.
- Temporarily increases resistance to ordinary stagger.
- Does not provide damage immunity.
- Does not provide permanent defense.

### Taunt behavior

- Applies a taunt effect to enemies within a 10-block radius that are currently targeting other players.
- Taunt duration: 5 seconds.
- Affected mobs redirect their targeting toward the player who activated Colossus.
- If a mob does not reach the taunting player before the taunt expires, it returns to normal target selection.
- If two players activate taunt simultaneously, affected mobs should target the closer player.

### Combat values

- Stamina cost: 70%.
- Internal cooldown: 15 seconds.

The taunt must not override boss-specific targeting immunities or other explicitly protected entities.

## Ability 2 — Gravity Amplificater

**Concept:** Lift the greatsword or greatswords and smash them into the ground, creating a localized ground-shattering effect.

### Activation and animation

- The player manually activates Gravity Amplificater using Ability 2.
- The player raises the greatsword or greatswords into the air.
- The player then performs a powerful downward ground slam.
- The weapon impact must be synchronized with the visual ground-shattering effect.

### Animation duration

- 2 seconds.

### Area effect

- Radius: 6 blocks.
- Create a visible ground-shattering effect around the impact location.
- Apply Slowness II to affected entities.
- Apply Nausea III to affected entities.
- Both effects last 7 seconds.
- Briefly slow nearby ordinary mobs.

### Combat values

- No additional damage.
- Internal cooldown: 20 seconds.
- Stamina cost: 50%.

The ability must not create permanent terrain destruction. The ground-shattering effect should be visual unless a configurable and safe temporary block effect is implemented.

## Ultimate — Titan's Earthshatter

**Concept:** A two-phase greatsword ultimate involving a weapon-assisted launch, aerial spinning attack and a powerful divine greatsword impact.

### Unlock requirements

- Unlock cost: 20 AP.
- Minimum cooldown: 15 minutes.
- The ultimate requires its corresponding greatsword abilities to be unlocked.

### Phase 1 — Weapon-assisted launch and aerial spin

The launch animation must differ according to the equipped weapon configuration.

**Single greatsword:**

- The player places the greatsword in front of themselves.
- The sword is used like a pole planted into the ground.
- The player pushes against the weapon and launches themselves into the air.
- The movement should visibly communicate that the player is using the sword as leverage.

**Dual greatswords:**

- The player uses one of the two greatswords to perform the same weapon-assisted launch.
- Use the same general launch concept, adapted to the dual-wielding animation.

**Shared aerial animation:**

- After launching, the player's body becomes horizontal.
- The player performs a vertical spinning attack while airborne.
- The movement direction must be based on the player's camera direction.
- Looking left or right must affect the horizontal direction of the spinning attack.
- The animation must be synchronized with the player's actual movement and attack hitbox.

### Phase 1 hit condition

- The player must hit a valid target during the launch/spinning sequence.
- If the player hits a target, the ultimate proceeds to Phase 2.
- If the player fails to hit anyone, the ultimate is cancelled.
- On a failed hit, the ultimate charge is reset to 0.
- A failed attempt must not play Phase 2.

### Phase 2 — Divine Earthshatter

After a successful hit:

1. Transition into Phase 2.
2. Create a dark atmospheric environment around the attacker and the selected target.
3. The dark environment must be optimized to avoid unnecessary performance loss.
4. The attacker performs a slow horizontal greatsword swing.
5. The attacker kicks the target.
6. The attacker drives the greatsword or greatswords into the ground.
7. A massive divine greatsword descends from above onto the selected target.
8. The descending weapon creates a powerful impact effect.

### Damage

- Final impact damage: 300% of base weapon damage.
- This is the damage value for the final phase.
- Do not increase this value simply because the animation has multiple visual attacks.

### Animation requirements

- Keep the overall animation relatively short and impactful.
- Avoid unnecessarily long cinematic sequences.
- The final divine greatsword impact must be the visual climax.
- The animation must remain synchronized between the attacker and target.

### Restrictions

- After completing both stages, stamina regeneration is disabled for 7 seconds.
- No additional maximum HP.
- No healing.
- No additional permanent defensive bonuses.

---

# 5. Dagger

All abilities in this category must require a compatible dagger.

## Ability 1 — Phantom Dodge

**Concept:** Enhance a successful Epic Fight dodge with a short teleport, temporary invisibility and damage avoidance.

### Activation and execution

- The player manually activates Phantom Dodge using Ability 1.
- The ability must be associated with a successful Epic Fight dodge.
- It must not activate merely because the player presses the dodge key.
- The dodge must be successfully registered by Epic Fight.

### Effects

- Brief damage immunity during the dodge animation.
- Teleports the player to a valid, unobstructed in-game position within 5 blocks.
- Grants true invisibility for 2 seconds.

### Animation and visual effects

- Use an appropriate dodge/teleport animation.
- The teleport must be visually clear.
- The player must not leave a permanent or continuously following afterimage.

### Combat values

- Internal cooldown: 15 seconds.
- Stamina cost: 30%.
- Cannot repeatedly trigger while already invisible.

### True invisibility compatibility

True invisibility must hide:

- Player model.
- Armor.
- Held weapons.
- Name tag.
- Sophisticated Backpack.
- Curios.
- Accessories.
- Relics.
- Supported cosmetic rendering layers.

Use compatible rendering hooks where available. Do not assume that applying Minecraft's ordinary invisibility potion effect hides every equipment layer.

## Ability 2 — Phantom Flash

**Concept:** A follow-up teleportation and invisibility ability after an eligible dagger dodge or counter.

### Activation and execution

- The player manually activates Phantom Flash using Ability 2.
- The ability can trigger following a successful eligible dagger dodge or counter.
- The required dodge or counter must be successfully registered before the effect executes.

### Animation and effects

- Create a short teleportation animation.
- Leave a fading afterimage at the original position.
- Grant 4 seconds of true invisibility.

### Combat values

- Internal cooldown: 10 seconds.
- Stamina cost: 25%.
- Shares an internal cooldown with Phantom Dodge to prevent continuous ability chaining.

The shared cooldown must be enforced server-side.

## Ultimate — Death Blossom

**Concept:** A visually inspired spinning dagger ultimate based on the general visual concept of Reaper's Death Blossom from Overwatch.

This is a visual inspiration only. Do not use copyrighted voice lines, copied audio, copied assets or copyrighted sound effects.

### Unlock requirements

- Unlock cost: 20 AP.
- Stamina cost: 80%.
- Minimum cooldown: 15 minutes before the ability can be activated again.

### Activation and animation

- The player manually activates Death Blossom using the Ultimate keybind.
- The player performs a continuous spinning dagger animation lasting 3 seconds.
- The animation must show the player spinning while using daggers.
- Spectral dagger trails and fading afterimages must appear.
- Small visual daggers should be thrown in random directions while the spinning animation is playing.
- These thrown daggers are visual effects and must not independently create extra damage unless explicitly configured.

### Damage area

- Radius: 5 blocks.
- All valid players and targets inside the area of effect receive damage.
- Targets outside the radius receive no damage.
- Targets behind walls must not receive damage.
- Use appropriate line-of-sight checks to prevent damage through solid walls.

### Damage intervals

- One damage interval every 0.2 seconds.
- Damage per interval: 40% of base dagger damage by default.
- Damage must not apply knockback.
- Damage fully bypasses armor by default.

### Movement restrictions

- The player may walk or run during the ultimate.
- Maximum movement speed during the spin: 1 block per second.
- The user cannot activate other abilities while Death Blossom is active.

### Configurable values

All of the following must be configurable:

- Spinning duration.
- Damage interval.
- Armor bypass behavior.
- Maximum walking/running speed.
- Damage per interval.
- Area radius.
- Stamina cost.

### Restrictions

- No healing.
- No lifesteal.
- No permanent damage bonuses.
- The ultimate must not charge other ultimates.

**Damage timing priority:** Death Blossom's specifically defined 0.2-second damage intervals take priority over the general ultimate damage-at-the-end rule. Its damage is applied through its configured intervals during the 3-second animation.

## Additional unlockable Dagger ability — Mirage

Mirage is an additional Dagger-exclusive ability that can be switched with Phantom Flash in the skill list.

It must not be equipped alongside Phantom Flash in the same ability slot.

### Unlock requirements

- Unlock cost: 4 AP.
- Stamina cost: 50%.
- Cooldown: exactly 15 minutes.

### Activation and decoy creation

- The player manually activates Mirage.
- Create a complete decoy of the player at the exact activation position.
- The decoy must use the player's actual skin, armor, held weapons and supported equipment.
- The decoy must look like a real player, not a transparent afterimage.
- The decoy must remain visually convincing.

### Activation visuals

- No teleportation sound.
- No teleportation particles.
- No visible afterimage during activation.

### Decoy behavior

- The decoy has zero attack damage.
- Ordinary mobs can target the decoy.
- The decoy disappears immediately when hit.
- The decoy also disappears automatically after 5 seconds.
- Boss encounters must not reset because of this ability.

### Original player behavior

- The original player performs a silent displacement.
- Grants true invisibility for 5 seconds.
- The displacement must not teleport through solid blocks or into unsafe locations.

The decoy must not be treated as an actual player for combat damage, player statistics or player death handling.

---

# 6. Uchigatana / Katana / Tachi

All abilities in this category must require a compatible Uchigatana, Katana or Tachi.

## Ability 1 — Moonlight Slash

**Concept:** A fast-drawn horizontal energy slash released in the direction the player is looking.

### Activation and execution

- The player manually activates Moonlight Slash using Ability 1.
- The player performs a quick-draw animation, drawing the Uchigatana from its sheath.
- The slash is released in the direction the player is looking.

### Projectile behavior

- Width: 3 blocks.
- Travel speed: 8 blocks per second.
- The slash must travel forward as a visible horizontal energy effect.
- Its hitbox must match its visible trajectory.

### Animation and movement

- The animation must include a quick draw of the Uchigatana from its sheath.
- The player is allowed to walk while performing the animation.
- The slash must visually originate from the weapon.

### Damage

- Damage: 140% of base weapon damage.

## Ability 2 — Soaring Draw

**Concept:** An anime-inspired rapid sword-drawing stance that allows up to five manually triggered attacks.

### Unlock requirements

- Unlock cost: 10 AP.
- Stamina cost: 80%.
- Cooldown: 17 seconds.

### Activation and stance

- The player manually activates Soaring Draw using Ability 2.
- The player enters a low sword-drawing stance.
- The stance lasts a maximum of 7 seconds.
- The player may perform up to 5 manually triggered attacks during the stance.

### Attack execution

- Each attack input triggers one animated slash on the target.
- Each successful strike deals 90% of base weapon damage.
- Rapid inputs should be queued and played correctly.
- Queued inputs must not break animation synchronization.
- The player must not be able to exceed the maximum of five attacks.

### Animation and visual effects

- Use a distinct sword-drawing stance.
- Each slash should have white and purple slash trails.
- Show a white, straight slash travelling from the player toward the direction they are looking.
- The effects must follow the actual attack direction.

### Movement restrictions

- The player can move at a maximum of 1 block per second during the animation.

### Ending conditions

- The stance ends after the fifth strike.
- The stance also ends when its 7-second duration expires.
- The player cannot indefinitely maintain or reactivate the stance.

## Ultimate — Shadow Samurai

**Concept:** An anime-inspired cinematic execution sequence involving a dark environment and a temporary shadow samurai.

### Unlock requirements

- Unlock cost: 20 AP.
- Minimum cooldown: 15 minutes.

### Activation and target acquisition

- The player manually activates Shadow Samurai using the Ultimate keybind.
- Activation opens a 6-second window to attack a valid mob or player.
- If the player successfully attacks a valid target during this window, the cinematic ultimate begins.
- If the player fails to hit a target before the window expires, follow the global failed-ultimate rules.

### Cinematic environment

- Once the hit is confirmed, create a black/dark environment around the attacker and selected target.
- The effect should make only a few nearby blocks visible.
- Do not globally change visibility for players outside the ultimate.
- Keep the visual effect optimized.

### Animation sequence

1. The target looks left and right in a confused manner.
2. The attacker emerges from the darkness.
3. The attacker performs one slash across the target's chest from behind.
4. A temporary shadow entity appears behind the target.
5. The shadow entity resembles a samurai wearing black samurai armor with a white outline and holding a katana.
6. The attacker and shadow samurai begin attacking the target together.
7. Both perform rapid katana/Uchigatana slashes for 3 seconds.
8. At the end, the attacker performs a final upward slash from the bottom to the top, down the middle of the target.

### Shadow entity behavior

- The shadow samurai is a temporary visual entity synchronized with the ultimate.
- It must not behave like an independently summoned mob.
- It must not independently acquire targets or attack other entities.
- Its attack animation and visual effects must be synchronized with the attacker.

### Camera

- Use a Mortal Kombat-style cinematic camera perspective during the animation.
- The camera effect must be client-side presentation.
- Other players must still see the animation from their normal camera perspective.

### Damage

- If the ultimate successfully lands, deal 400% of base weapon damage.

---

# 7. Rapier

All abilities in this category must require a compatible rapier.

## Ability 1 — Mirage Thrust

**Concept:** Enhance a successful rapier attack with three rapid spectral thrust effects.

### Activation and execution

- The player manually activates Mirage Thrust using Ability 1.
- The ability prepares an eligible rapier attack.
- Following a successful attack, perform three rapid spectral thrust effects.

### Animation and visual effects

- Use rapid thrusting animations.
- Show blue and white afterimages.
- Each thrust must be synchronized with its damage event.

### Combat values

- Maximum combined damage: 130% of base weapon damage.
- Internal cooldown: 8 seconds.
- Stamina cost: 40%.

The three thrusts must share the 130% combined damage budget. Do not apply 130% damage three separate times.

## Ability 2 — Riposte

**Concept:** A timed defensive parry followed by two rapid shoulder slashes and a finishing kick.

### Activation and execution

- The player manually activates Riposte using Ability 2.
- The ability opens a 1-second parry opportunity window.
- If a successful timed parry occurs during that window, execute the Riposte sequence.
- An unsuccessful parry must not execute the attack sequence.

### Animation sequence

1. Register the successful timed parry.
2. Perform two animated shoulder slashes.
3. Show spectral afterimages during both slashes.
4. Finish with an animated kick.

### Damage and knockback

- Each additional slash deals 25% of base rapier damage.
- The finishing kick applies up to 2 blocks of in-game knockback.

### Combat values

- Internal cooldown: 3 seconds.
- Stamina cost: 25%.
- Parry opportunity window: 1 second.

The ability must not trigger repeatedly from one incoming attack.

## Ultimate — Starlight Waltz

**Concept:** A cinematic rapier execution involving a darkened environment, disarming motion, rapid thrusts and a finishing kick.

### Unlock requirements

- Unlock cost: 20 AP.
- Stamina cost: 80%.
- Minimum cooldown: 15 minutes.

### Activation and target acquisition

- The player manually activates Starlight Waltz.
- Activation opens a 6-second window to hit a valid target with the rapier.
- The ultimate only proceeds after a successful hit.
- If the hit window expires without a successful hit, follow the global failed-ultimate rules.

### Cinematic environment

- Darken the environment around the attacker and target.
- Limit the visible environment to a maximum of approximately 1 chunk.
- Do not apply this effect globally to players outside the ultimate.

### Animation sequence

1. The target runs toward the attacker as part of the scripted animation.
2. The attacker performs a swift rapier movement.
3. The attacker knocks or throws the target's weapon away.
4. The attacker moves into an elegant combat stance.
5. The attacker performs rapid point stabs toward the target for 3 seconds.
6. Each thrust must have its own spectral afterimage.
7. The attacker performs a final stab in the middle of the target's chest.
8. While the rapier remains in the target during the scripted animation, the attacker kicks the target backward.
9. At the end, the target telepathically recalls their weapon into their hand.

### Camera

- Use a Mortal Kombat-style cinematic camera.
- The camera must not interfere with server-side combat or movement synchronization.

### Damage

- Total damage: 400% of base weapon damage.

The individual visual thrusts must not multiply the configured total damage beyond 400%.

---

# 8. Bow / P1nero's Epic Bow / Vanilla Bow / Compatible Fantasy Bows

All abilities in this category must require a compatible bow.

Support:

- P1nero's Epic Bow.
- Vanilla bows.
- Compatible Fantasy Weapons bows.
- Other bows only when their Epic Fight weapon capabilities are verified as compatible.

## Ability 1 — Quick Shot

**Concept:** Temporarily enhance bow drawing and release speed using dedicated anime-style animations.

### Activation and effects

- The player manually activates Quick Shot using Ability 1.
- The effect lasts for 3 seconds or 10 bow shots, whichever happens first.
- Temporarily enhances bow drawing and release speed.
- Bow release must be effectively instant during the ability.

### Animation

- Use a dedicated rapid-release animation.
- The animation must visually communicate rapid bow shooting.
- Do not simply increase the normal bow animation speed without implementing the dedicated ability animation.

### Arrow behavior

- Does not increase arrow damage.
- Arrows travel at high speed.
- Arrows have no gravity.
- Use blue-looking spectral arrows.
- Spectral arrows do not consume or use normal physical arrows for their visual projectile.
- Spectral arrows disappear after hitting a target through a fading effect.
- They deal the same damage as normal arrows.

### Combat values

- Internal cooldown: 8 seconds.
- Stamina cost: 40%.

## Ability 2 — Phantom Arrow

**Concept:** A backward aerial bow attack followed by a spectral arrow release, decoy creation and teleportation.

### Unlock requirements

- Unlock cost: 9 AP.
- Stamina cost: 60%.
- Cooldown: 60 seconds.

### Activation and movement

- The player manually activates Phantom Arrow using Ability 2.
- Perform an animated backward aerial movement.
- The movement should travel approximately 3 blocks upward and 3 blocks backward.
- The animation must clearly show the player moving backward through the air.

### Arrow release

The arrow must be released during the aerial animation.

**When Epic Fight target lock is enabled:**

- Automatically aim at the locked target.
- Use an extremely fast draw and release.
- The arrow must travel toward the selected target.

**When target lock is disabled:**

- Shoot in the direction the player is looking.
- Do not automatically redirect the arrow toward another target.

### Spectral arrow properties

- Spectral projectile.
- No gravity.
- High travel speed.
- Same damage as a normal arrow.
- Applies 1 block of knockback.
- Its visual appearance must be distinct from an ordinary arrow.

### Landing and teleportation

- Upon landing, play an Ender Pearl teleportation sound.
- Do not play Ender Pearl teleportation particles.
- Create a full player-shaped decoy.
- Teleport the original player to a valid nearby position.
- The teleport must not pass through solid blocks or place the player in unsafe locations.

### Invisibility and speed

- Grants 6 seconds of true invisibility.
- Grants Speed II.

### Decoy behavior

- Decoy deals no damage.
- Decoy disappears immediately when hit.
- Decoy lifetime: 8 seconds.
- Decoy must visually resemble the player.

### Restrictions

- Cannot teleport through solid blocks.
- Cannot teleport into unsafe locations.
- Must not create an independently attacking entity.

## Ultimate — Dragon's Blood Bulls Eye

**Concept:** A cinematic dragon-themed bow ultimate using a special Dragon Arrow followed by a massive spectral arrow barrage.

### Unlock requirements

- Minimum cooldown: 15 minutes.

### Activation and arrow preparation

- The player manually activates Dragon's Blood Bulls Eye.
- Upon activation, the current bow arrow changes into a Dragon Arrow.
- The Dragon Arrow must have an An Ying / Yin-Yang-inspired visual design.
- Phantom Arrow's automatic aiming must be disabled during this ultimate.
- The player must manually aim and hit the intended target with the Dragon Arrow.

### Target hit condition

- The ultimate only proceeds after the Dragon Arrow successfully hits a valid target.
- If the Dragon Arrow misses, follow the global failed-ultimate rules.

### Damage

- Damage: 800% of base weapon damage.
- The 800% multiplier is the actual intended damage value.
- Do not interpret this as 30 vanilla arrows.
- Do not calculate damage by spawning 30 ordinary arrows.
- Do not replace the 800% multiplier with an arrow-count-based damage calculation.

### Cinematic environment

- Dark atmospheric environment.
- Maximum visible environment of approximately 1 chunk for the attacker and target.
- Cinematic camera view.
- Players outside the ultimate must not receive the black environment effect.

### Animation sequence

1. The Dragon Arrow successfully hits the target.
2. The cinematic animation begins.
3. The environment becomes dark and atmospheric.
4. From within the black fog or mist, a barrage of spectral arrows emerges from every direction.
5. All arrows travel toward the selected target at high speed.
6. Each arrow leaves a visible light-beam effect.
7. The attacker takes a low bow-drawing stance.
8. The attacker appears to charge the bow with power.
9. The attacker releases the charged attack.
10. Two Chinese-style snake dragons emerge from within the released arrow.
11. The dragons pass through the target as part of the final visual effect.

### Visual requirements

- Dark fog/mist.
- High-speed spectral arrows.
- Light-beam trails.
- A powerful low bow-drawing stance.
- Two large Chinese-style snake dragons.
- Smooth animation transitions.
- The visual barrage must not generate dozens of independently damaging arrows.

The ultimate's actual damage must remain 800% of base weapon damage, regardless of how many arrows appear visually.

---

# 9. Skill tree integration

Integrate Master Battle Arts into Infernal Might.

## Root node

- Place a Master Battle Arts root node far to the left.
- Root unlock cost: 0 AP.
- Unlocking Flash Step reveals a separate Master Battle Arts sidebar tab.

## Master Battle Arts sidebar

- Create a separate Master Battle Arts tab.
- Use custom pixel-art artwork depicting an anime swordsman in a low sword-drawing stance.
- The artwork must be original and fit the existing skill tree interface.

## Weapon mastery structure

- Use a separate mastery node for each weapon category.
- Each mastery node costs 0 AP.
- Each weapon mastery contains:
  - Ability 1 branch.
  - Ability 2 branch.
  - Ultimate branch.

## Unlock requirements

- Ultimate abilities require both corresponding weapon abilities to be unlocked.
- Mirage is an additional Dagger-exclusive branch.
- Mirage must be switchable with Phantom Flash.
- The player must not equip Phantom Flash and Mirage in the same slot simultaneously.

## Icons and artwork

- Use actual iron weapon item textures from Epic Fight for mastery icons.
- Use unique artwork for every ability.
- Do not reuse the same generic icon for every ability.
- Ensure all icons are readable at the actual skill tree display size.

## Node descriptions

- Holding Shift while hovering over a node displays its complete description.
- Show:
  - Ability description.
  - Stamina cost.
  - Cooldown.
  - Unlock requirements.
  - AP cost.
  - Weapon compatibility.
  - Important activation conditions.

## Persistence

- Preserve previously unlocked skills when updating the addon.
- Do not reset player progression when changing skill tree layouts or adding new abilities.
- Use stable skill identifiers and migration logic when necessary.

---

# 10. Global balancing and combat rules

These rules apply to the entire addon.

## 10.1 Ultimate cinematic protection

During a cinematic ultimate:

- The attacker and selected target gain protection from unrelated outside damage.
- Both are prevented from performing uncontrolled voluntary movement.
- Both follow the scripted animation and movement sequence.
- Only the attacker and selected target are affected by the cinematic lock.
- Other players and mobs must continue behaving normally.
- The ultimate must not globally freeze the world.
- The attacker and target must be released correctly when the ultimate ends, is cancelled or encounters an error.

Do not permanently immobilize players or entities if an animation fails.

## 10.2 Ultimate damage timing

For cinematic ultimates:

- The configured total damage is dealt once, after the ultimate animation finishes.
- Do not apply the full ultimate damage separately during every visual attack.
- The final damage must respect the configured ultimate multiplier.
- Visual attacks may occur throughout the animation without independently multiplying the total damage.

**Exception:** Death Blossom explicitly uses damage intervals every 0.2 seconds during its 3-second animation. Its specific interval-based damage behavior takes priority over this general rule.

## 10.3 Boss damage

- Ultimates must have significantly reduced effectiveness against bosses.
- Boss damage reduction must be configurable.
- Respect Epic Fight's existing boss and damage immunity systems.
- Do not assume that every boss uses the same entity class or damage behavior.
- Avoid bypassing boss immunities unless explicitly configured.

## 10.4 Health and healing restrictions

- No additional maximum HP.
- No healing.
- No lifesteal.
- No permanent damage bonuses.
- No permanent armor bonuses.
- No unlimited stamina.

## 10.5 Ultimate charge system

Add an ultimate charge meter.

The charge system must be based on damage dealt with the corresponding weapon category.

Each weapon category must have its own independently configurable charge requirement.

### Charge behavior

- Damage dealt with a specific weapon contributes to that weapon category's ultimate meter.
- Different weapon categories must have different configurable thresholds.
- Do not use one universal damage threshold for every weapon.
- The minimum initial testing reference is 1,200 damage.
- This is a starting reference, not a fixed universal requirement.
- Actual thresholds must be calibrated through testing to make normal legitimate combat take approximately 20–30 minutes to charge an ultimate.
- Different weapons have different damage outputs and hit rates, so their thresholds must be balanced individually.

### Damage eligibility

- Only legitimate combat damage should contribute.
- Mobs from spawners or XP farms must not contribute to ultimate charge.
- Damage dealt during an ultimate must not contribute to ultimate charge.
- Prevent charge farming through repeated attacks against artificially generated, summoned or otherwise exploitative targets.
- Use configurable eligibility rules and per-target diminishing returns or caps where necessary.
- Legitimate natural mobs and bosses should be eligible according to configurable server rules.

### Ultimate independence and global lockout

- Every weapon category has its own charge meter.
- Ultimate meters may be full simultaneously.
- However, ultimates must not be used one immediately after another.
- Example: If the Dagger and Sword ultimate meters are both full, activating Death Blossom must prevent the player from immediately switching to a sword and activating Blade Dance.
- Implement a global ultimate lockout shared across weapon categories.
- The global lockout must be configurable and must not be bypassed by switching weapons.

### Ultimates that require a hit or parry

For ultimates that require a hit or parry during an activation window:

- If the window expires without the required action, the ultimate is cancelled.
- The ultimate meter is reset to 0.
- No cinematic animation should play.
- The cooldown rules still apply.

### Ultimates that activate directly

For ultimates such as Death Blossom:

- Activation begins the ultimate directly.
- They do not require a separate hit or parry window unless explicitly specified.
- Damage dealt during the ultimate must not recharge the ultimate meter.

## 10.6 Ultimate cooldowns

**Every ultimate must have a minimum cooldown of 15 minutes.**

This is a strict requirement.

- No ultimate may be activated again before 15 minutes have passed.
- This applies even if the ultimate is configured with a shorter cooldown elsewhere.
- The minimum must be enforced server-side.
- Cooldowns must not reset when switching weapons.
- Cooldowns must not reset when disconnecting.
- Cooldowns must not reset when changing dimensions.
- Cooldowns must not reset when restarting the server.
- Failed ultimate attempts must also apply the minimum 15-minute cooldown.
- The cooldown begins when the ultimate is activated, not when its animation finishes.

If an ability has a longer configured cooldown, use the longer cooldown.

## 10.7 Ability cooldowns and stamina

- Passive ability slots must have internal cooldowns.
- Passive ability slots are unavailable during Ultimate Attacks.
- All stamina costs must use Epic Fight's existing Forbidden Strength resource mechanic.
- Do not create a separate incompatible stamina system.
- Stamina costs must be configurable server-side.
- Add a configurable stamina regeneration delay.
- Support ability-specific stamina regeneration restrictions, such as Titan's Earthshatter.

## 10.8 Configurable values

All of the following must be configurable server-side:

- Stamina costs.
- Cooldowns.
- Damage multipliers.
- Ultimate damage.
- Ultimate charge thresholds.
- Charge eligibility rules.
- Charge diminishing returns.
- Ability durations.
- Animation durations where supported.
- Projectile speed.
- Projectile distance.
- Projectile radius.
- Area-of-effect radius.
- Knockback.
- Armor bypass.
- Boss damage reduction.
- Stamina regeneration delay.
- Global ultimate lockout.
- Visual effect intensity.
- Low-performance visual settings.

Use a clear configuration structure with comments explaining each value.

## 10.9 Server-side validation

- All ability activation requests must be validated server-side.
- Clients must not be able to grant themselves free abilities, stamina, damage or cooldown resets.
- Validate weapon compatibility.
- Validate AP unlock requirements.
- Validate cooldowns.
- Validate stamina.
- Validate target validity.
- Validate hit and parry windows.
- Validate ultimate charge.
- Validate line of sight where required.
- Prevent duplicate activation packets.
- Prevent animation events from applying damage more than once.
- Prevent clients from modifying authoritative combat results.

---

# 11. Animation and visual requirements

Animation quality is a major part of this addon.

Do not simply assign existing basic Epic Fight attack animations and call them custom abilities.

Each ultimate must have a recognizable animation sequence, unique visual effects and properly synchronized animation events.

## 11.1 Animation implementation

- Inspect Epic Fight's actual animation system and available animation assets.
- Use native Epic Fight animations where appropriate.
- Create original animation assets when necessary.
- Use SLM: Epic Fight for animation phase hooks and particle effects if its API is compatible.
- Other animation libraries may be used when necessary, provided they are compatible with the required environment.
- Do not invent animation APIs.
- Do not substitute an unrelated basic attack animation when a custom sequence is required.

## 11.2 Animation event synchronization

Animations must control actual gameplay events.

For example:

- A sword slash must deal damage when the sword reaches the target, not immediately when the animation starts.
- Projectile release must occur at the correct point in the animation.
- Teleportation must occur at its designated animation event.
- Ground impacts must synchronize with the actual impact.
- Knockback must occur at the appropriate moment.
- Target movement must follow the scripted sequence.
- Final ultimate damage must be applied at the correct completion event.

Do not implement animations and combat logic as unrelated systems that merely happen to run at the same time.

## 11.3 Cinematic camera

- Every ultimate should have a cinematic visual presentation.
- Use appropriate camera movement and framing.
- Camera effects must be client-side.
- Camera effects must not alter server-side hit detection, actual player orientation or world visibility.
- The attacker and target may receive the cinematic camera treatment locally.
- Other players must see the animation from their normal camera perspective.

## 11.4 Multiplayer visibility

All important effects must be visible to other players on dedicated multiplayer servers.

The black/dark environment effect used by some ultimates must only affect the intended cinematic participants.

Players outside the ultimate must continue seeing the normal world and the animation.

Example: During Dragon's Blood Bulls Eye, players outside the ultimate should see the arrows emerge from the dark area and travel toward the target at high speed, leaving their light-beam effects. They must not receive the black background or restricted visibility effect.

Synchronize:

- Attacker animations.
- Target animations.
- Projectile visuals.
- Particles.
- Afterimages.
- Teleportation.
- Damage events.
- Ultimate start and end events.

## 11.5 Performance options

Add visual settings for players with low-end PCs.

Players must be able to reduce or disable expensive effects without changing actual combat mechanics.

Provide options to:

- Disable high-density particles.
- Reduce particle counts.
- Disable or reduce afterimages.
- Reduce visual trails.
- Reduce camera effects.
- Disable nonessential environmental effects.
- Reduce visual projectile detail.
- Use simplified ultimate effects.

Disabling visual effects must never disable the underlying damage, targeting, animation synchronization or ability functionality.

The addon must avoid unnecessary entity spawning and excessive network packets.

---

# 12. Development and testing requirements

## 12.1 Inspect dependencies before implementation

Before writing the addon:

- Inspect the actual Epic Fight dependency JAR.
- Inspect Epic Fight Skill Tree's API and integration points.
- Inspect Weapons of Miracles.
- Inspect Dual Greatswords.
- Inspect P1nero's Epic Bow.
- Inspect Rapier for Epic Fight.
- Inspect Fantasy Weapons.
- Inspect SLM: Epic Fight and SL Library if used.
- Identify the actual weapon capability registration system.
- Identify the actual animation registration and playback system.
- Identify the actual skill tree registration and persistence system.
- Identify the actual damage, stamina and cooldown APIs.
- Identify the actual networking and server validation requirements.

Do not assume that APIs from other Minecraft or Epic Fight versions are compatible.

## 12.2 Implement the entire addon in one project

Implement the complete addon in a single project rather than releasing many small updates.

Do not provide a sequence of incomplete versions that each implement only one ability.

The goal is a complete, integrated project that can be built and tested as a whole.

## 12.3 Animation and implementation verification

For every ability, verify:

- Activation keybind.
- Weapon compatibility.
- Unlock requirements.
- Stamina cost.
- Cooldown.
- Animation playback.
- Animation event synchronization.
- Movement.
- Target selection.
- Damage calculation.
- Visual effects.
- Multiplayer synchronization.
- Cancellation behavior.
- Edge cases.

If an animation, API or feature cannot be implemented as specified, clearly report the limitation.

Do not silently replace the intended ability with a simplified placeholder.

## 12.4 Compilation and testing

- Compile the project.
- Resolve compilation errors before delivery.
- Test on the specified Minecraft and NeoForge versions.
- Test dedicated-server compatibility wherever possible.
- Test both single-player and multiplayer behavior.
- Test ability cooldown persistence after reconnecting.
- Test weapon switching.
- Test dimension changes.
- Test ultimate charge behavior.
- Test boss damage reduction.
- Test PvP restrictions.
- Test low-performance visual settings.
- Test interactions with the listed dependencies.

## 12.5 Required deliverables

Provide:

1. Complete Java source project.
2. Gradle build configuration.
3. Windows `build-windows.bat` script.
4. Compiled JAR if the environment supports compilation.
5. Server configuration files.
6. Detailed implementation report.
7. Testing checklist covering every ability.
8. Explicit list of unfinished or unverified features.
9. Clear instructions for building and installing the addon.

Do not mark placeholder animations, incomplete abilities or untested compatibility features as fully implemented.

---

# 13. Important implementation priorities

Follow these priorities when making technical decisions:

1. **Preserve the ability designs.** Do not redesign, simplify or replace the described abilities without explicit approval.
2. **Preserve all specified combat values.** Do not arbitrarily change damage multipliers, stamina costs, cooldowns, distances, durations or AP requirements.
3. **Preserve manual activation.** The two weapon ability slots are manually activated slots, not ordinary automatic passive effects.
4. **Preserve animation intent.** The animation sequence is part of the ability itself, not optional decoration.
5. **Preserve weapon restrictions.** Weapon-specific abilities must only work with compatible weapon categories.
6. **Preserve multiplayer functionality.** Combat results must be server-authoritative and visible to other players.
7. **Preserve performance.** Visual quality must not come at the cost of excessive entity spawning, unnecessary packets or avoidable performance drops.
8. **Preserve progression.** Skill unlocks and cooldowns must persist correctly.

## 13.1 Handling ambiguous or conflicting instructions

Do not silently invent missing mechanics or change values to make implementation easier.

If two requirements appear to conflict:

- Prefer the more specific ability description over a general rule when the intended exception is clear.
- Death Blossom's explicitly specified interval damage is an exception to the general ultimate damage-at-the-end rule.
- The universal 15-minute minimum ultimate cooldown overrides any shorter ultimate cooldown.
- The 800% Bow Ultimate damage multiplier is authoritative; do not replace it with an arrow-count calculation.
- The 300% Greatsword Ultimate damage multiplier is authoritative for its final phase.
- The two weapon ability slots are manually activated, even where an ability requires a follow-up attack, dodge or parry.

If a conflict cannot be resolved from these instructions, list it in the implementation report and ask for clarification rather than silently choosing a different design.

**The final result should feel like a cohesive, polished Epic Fight combat expansion with original animations, recognizable ability identities, controlled damage, meaningful cooldowns and reliable multiplayer support.**