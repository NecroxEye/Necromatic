# Master Battle Arts

Necromatic is the source repository for a Minecraft 1.21.1 NeoForge addon for Epic Fight. The [original specification](docs/specification.md) defines the abilities and progression. The [implementation report](docs/implementation-report.md) and [test checklist](docs/testing-checklist.md) track delivery and verification.

## Build prerequisites

- Install a Java 21 JDK. On Windows, `build-windows.bat` checks `JAVA21_HOME`, `JAVA_HOME`, the default Eclipse Adoptium install directory, and your `PATH`. On Linux, set `JAVA_HOME` to the Java 21 JDK directory.
- Create a `libs` folder next to `build-windows.bat`. Copy the Minecraft 1.21.1 NeoForge releases of Epic Fight and Epic Fight: Skill Tree into it. Keep their original names, `epic-fight-21.17.3.1-mc1.21.1-neoforge.jar` and `epicfight-skilltree-neoforge-21.3.3-1.21.1.jar`. The shorter names from earlier versions of this README still work. Keep third-party JARs outside Git.
- For compatibility testing, place matching NeoForge builds of Weapons of Miracles, Dual Greatswords, P1nero's Epic Bow, Rapier for Epic Fight, Fantasy Weapons, and their required dependencies in `libs/`.

## Build and installation

Run `build-windows.bat` on Windows or `./gradlew build` on Linux. The wrapper downloads a checksum-pinned Gradle distribution. The build checks that the required JARs and implementation sources exist before packaging. To check just the dependency files on Windows, run `gradlew.bat verifyModDependencies` from a Command Prompt configured with Java 21.

If the Windows script cannot find a Java 21 JDK, install one with `winget install --id EclipseAdoptium.Temurin.21.JDK --exact` and reopen Command Prompt. For a custom install location, run `set "JAVA21_HOME=C:\path\to\jdk-21"` in the same Command Prompt before running the build script. Use the JDK folder containing `bin`.

After a successful build, copy the addon's JAR from `build/libs/` into the Minecraft client and dedicated server `mods/` folders alongside the two required mods and any chosen compatible weapon mods. The build files are currently preparatory. There is no installable addon yet.
