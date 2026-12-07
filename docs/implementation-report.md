# Master Battle Arts implementation report

## Delivered

- Unedited requirements in [specification.md](specification.md).
- Gradle wrapper, Java 21 toolchain configuration, NeoForge development run definitions, local dependency inputs, and a Windows build entry point.
- [Testing checklist](testing-checklist.md) covering all 21 abilities and cross-cutting multiplayer and progression requirements.

NeoForge 21.1.268 was selected as the build baseline from the official Minecraft 1.21.1 NeoForge MDK. Compatibility with the exact Epic Fight stack still needs verification.

## Dependency inspection

The specification requires inspecting the actual dependency JARs before implementing the addon. The checkout and uploaded material contained no dependency JARs. The cloud proxy returned HTTP 403 for Modrinth's API, CDN, CurseForge, CurseMaven and the NeoForge Maven repository. The public Epic Fight GitHub repository was reachable, but had no exact `21.17.3.1` tag or GitHub release. The source branch alone cannot establish the shipped API for that version.

Required inspection inputs are Epic Fight 21.17.3.1, Epic Fight Skill Tree 21.3.3, and the intended 1.21.1 NeoForge releases of Weapons of Miracles, Dual Greatswords, P1nero's Epic Bow, Rapier for Epic Fight and Fantasy Weapons. Also capture their declared dependencies and verify launch compatibility.

## Outstanding

All addon implementation remains pending, including Java source, server configuration, keybindings, combat mechanics, compatibility, skill tree, persistence, animations, artwork, camera and visual effects. No compiled addon JAR or gameplay test result is available. The build checks guard against accidentally packaging an empty addon as a release.

## Build verification

The Gradle wrapper JAR matched Gradle's published SHA-256 checksum. Gradle 8.14.3 bootstrapped successfully with the cloud HTTPS proxy and verified its distribution checksum. The input check reported both missing required mod JARs. With a checksum-verified Java 21 JDK, the full Linux build reached `createMinecraftArtifacts` and failed because the proxy returned HTTP 403 for NeoForm Runtime 2.0.31 on `maven.neoforged.net`. The Windows batch file was reviewed on Linux and still needs a Windows run.
