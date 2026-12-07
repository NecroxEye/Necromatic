# Master Battle Arts implementation report

## Delivered

- Unedited requirements in [specification.md](specification.md).
- Gradle wrapper, Java 21 toolchain configuration, NeoForge development run definitions, local dependency inputs, and a Windows build entry point.
- [Testing checklist](testing-checklist.md) covering all 21 abilities and cross-cutting multiplayer and progression requirements.

NeoForge 21.1.268 was selected as the build baseline from the official Minecraft 1.21.1 NeoForge MDK. Compatibility with the exact Epic Fight stack still needs verification.

## Dependency inspection

The uploaded JARs identify themselves as `epicfight` 21.17.3.1 and `epicskills` 21.3.3. Both declare NeoForge 21.1.219 or later and their Minecraft ranges include 1.21.1. The Skill Tree JAR declares Epic Fight 21.12.1 or later.

- Epic Fight exposes weapon categories through `EpicFightCapabilities.getItemCapability` and `CapabilityItem.getWeaponCategory`. `PlayerPatch` exposes stamina reads, validation and updates. `EpicFightEventHooks.Entity` exposes damage and dodge hooks.
- Epic Fight registers animations through `AnimationManager.AnimationRegistryEvent` and `AnimationBuilder.nextAccessor`. `LivingEntityPatch.playAnimationSynchronized` is available for playback.
- Skill Tree registers data under `epicskills/tree` and `epicskills/entry`, as shown by its bundled JSON. `SkillTreeProgression.getNodeState` is available for unlock checks and the class exposes NBT serialization. `AbilityPoints` exposes the player balance.

These are static JAR findings. Runtime launch, behavior and cross-mod compatibility remain unverified. The intended 1.21.1 NeoForge releases of Weapons of Miracles, Dual Greatswords, P1nero's Epic Bow, Rapier for Epic Fight and Fantasy Weapons remain required for the specification's inspection step. The cloud proxy blocked the mod download hosts.

## Outstanding

All addon implementation remains pending, including Java source, server configuration, keybindings, combat mechanics, compatibility, skill tree, persistence, animations, artwork, camera and visual effects. No compiled addon JAR or gameplay test result is available. The build checks guard against accidentally packaging an empty addon as a release.

## Build verification

The Gradle wrapper JAR matched Gradle's published SHA-256 checksum. Gradle 8.14.3 bootstrapped successfully with the cloud HTTPS proxy and verified its distribution checksum. The user confirmed the Windows launcher selected Java 21. `verifyModDependencies` passed using the uploaded JARs and their original filenames. With a checksum-verified Java 21 JDK, the full Linux build reached `createMinecraftArtifacts` and failed because the proxy returned HTTP 403 for NeoForm Runtime 2.0.31 on `maven.neoforged.net`.
