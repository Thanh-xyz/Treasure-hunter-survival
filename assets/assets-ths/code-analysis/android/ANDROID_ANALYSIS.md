# Android wrapper and protection analysis

- Package: `com.megacombat.treasurehunter`
- Application class: `com.pairip.application.Application`
- Permissions: 19
- Android components: 54
- Smali classes: 22648
- Pairip classes: 47
- Classes under the game Android package: 3
- Native ARM64 libraries: 9
- Unity scripting assemblies: 199

The Android game package contains only generated resource classes (`R`). Gameplay logic is not
implemented in Java/smali; it is compiled into `libil2cpp.so`. The application starts through
`com.pairip.application.Application`, and `libil2cpp.so` depends on `libpairipcore.so`.

Protection indicators include Pairip licensing/signature checks, Google Play Integrity, ACTk
anti-cheat types and OPS Obfuscator. These can interfere with generic IL2CPP recovery tools.

No servers were contacted. Endpoint files contain only strings statically embedded in the client.
