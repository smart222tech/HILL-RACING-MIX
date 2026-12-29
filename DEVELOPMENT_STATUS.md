# Development Status

Project: RIDGE RUSH  
Publisher: PVUL  
Creator credit: Pavel  
Repository: smart222tech/RIDGE-RUSH  
Development branch: main  
Version target: 0.3.1 / Build 004  
Android application ID: com.pvul.ridgerush

## Implemented in source
- Exact game and Android launcher title: RIDGE RUSH.
- 29 garage rides, including Cow, Roller Skates, Rubber Duck, Office Chair, Pogo Stick, Wheelbarrow Racer and Fridge on Wheels.
- Individual visual silhouettes and ride-specific physics tuning for all seven new rides.
- All existing paid vehicle prices reduced by at least 30%; free starter remains free. Stage and upgrade prices are unchanged.
- Optional offline Canyon soundtrack: Mammoth by congusbongus, CC BY 4.0 / OGA-BY 4.0. Procedural music remains the fallback.
- German and Russian localisations for all seven new rides.
- Android APK and AAB export presets; AAB target SDK is Android 16 / API 36.
- GitHub Actions workflow runs tests, exports APK, and conditionally signs the AAB with the permanent upload key when the four repository secrets are present.
- Public privacy policy and localized in-game Settings link.
- Google Play internal-testing release notes and setup checklist.

## Preserved
- Existing two-wheel suspension architecture, stages, terrain generation, coin/fuel placement, upgrades, save format and delayed crash-results sequence.
- EN / DE / RU language selection, existing vehicle catalogue and procedural engine / effects / stage music.
- Original MIT licence notice and PVUL author credit.

## Verification state
- Build 004 GitHub Actions run 52574898125 succeeded (run 36).
- Regression suite: 957 checks, 0 failed.
- APK and AAB exported successfully; both are debug-signed because the four upload-key secrets were not present.
- APK manifest verified: com.pvul.ridgerush, version 0.3.1, versionCode 1036, compileSdk / platformBuildVersion 36.
- Release: https://github.com/smart222tech/RIDGE-RUSH/releases/tag/v0.3.1-play-build-36.
- Generated upload keystore SHA-256: 52:2F:79:EF:B8:72:10:BC:D4:3E:BD:AB:DD:F0:7B:0E:93:3C:9F:41:28:94:B9:7C:89:05:24:BB:8E:00:46:64.
- GitHub Actions signing secrets are still missing. Do not upload the Build 004 AAB to Play until a new upload-key-signed AAB is generated.
- Build 004 source changes are committed to main; the new CI run must verify the Android 16 export and tests.
- Permanent upload keystore generated; SHA-256 certificate fingerprint: 52:2F:79:EF:B8:72:10:BC:D4:3E:BD:AB:DD:F0:7B:0E:93:3C:9F:41:28:94:B9:7C:89:05:24:BB:8E:00:46:64.
- GitHub Actions signing secrets are not yet configured; until they are added, the workflow deliberately publishes a debug-signed AAB only for CI verification.
- Package ID remains com.pvul.ridgerush; target SDK is 36; app version target is 0.3.1.
- Build 003 has been merged into main via PR #2.
- GitHub Actions run 52569273710 completed successfully: 957 checks, 0 failed; APK and AAB exports both passed.
- Release v0.3.0-build-19 contains ridge-rush.apk and ridge-rush.aab (versionCode 1019).
- Physical-device testing has not been performed.
- Build 003 APK/AAB were debug-signed. Build 004 introduces upload-key signing but requires the user to add four repository secrets before the AAB is Play-uploadable.

## Known limitations
- The cow and new novelty rides use the shared two-wheel physics solver with custom silhouettes; they are not articulated biological simulations.
- The Canyon track uses the Mammoth loop only when the optional audio asset is successfully fetched and imported; otherwise procedural music is used.
- Permanent Play signing requires the user's private release keystore and credentials to be added as repository secrets. The workflow never generates or publishes a replacement Play identity.
