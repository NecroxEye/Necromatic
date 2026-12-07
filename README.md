# Master Battle Arts

Necromatic is the source repository for a Minecraft 1.21.1 NeoForge addon for Epic Fight. The [original specification](docs/specification.md) defines the abilities and progression. The [implementation report](docs/implementation-report.md) and [test checklist](docs/testing-checklist.md) track delivery and verification.

## Build prerequisites

- Install a Java 21 JDK and set `JAVA_HOME` to its installation directory.
- Place the Minecraft 1.21.1 NeoForge releases of Epic Fight 21.17.3.1 and Epic Fight Skill Tree 21.3.3 in a local `libs/` directory. Name the files `epic-fight-21.17.3.1.jar` and `epic-fight-skill-tree-21.3.3.jar`. Keep third-party JARs outside Git.
- For compatibility testing, place matching NeoForge builds of Weapons of Miracles, Dual Greatswords, P1nero's Epic Bow, Rapier for Epic Fight, Fantasy Weapons, and their required dependencies in `libs/`.

## Build and installation

Run `build-windows.bat` on Windows or `./gradlew build` on Linux. The wrapper downloads a checksum-pinned Gradle distribution. The build checks that the required JARs and implementation sources exist before packaging.

After a successful build, copy the addon's JAR from `build/libs/` into the Minecraft client and dedicated server `mods/` folders alongside the two required mods and any chosen compatible weapon mods. The build files are currently preparatory. There is no installable addon yet.
