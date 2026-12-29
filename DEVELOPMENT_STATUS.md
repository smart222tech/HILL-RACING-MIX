# Development Status

Project: RIDGE RUSH  
Publisher: PVUL  
Creator credit: Pavel  
Repository: smart222tech/RIDGE-RUSH  
Development branch: main  
Version target: 0.3.0 / Build 003  
Android application ID: com.pvul.ridgerush

## Implemented in source
- Exact game and Android launcher title: RIDGE RUSH.
- 29 garage rides, including Cow, Roller Skates, Rubber Duck, Office Chair, Pogo Stick, Wheelbarrow Racer and Fridge on Wheels.
- Individual visual silhouettes and ride-specific physics tuning for all seven new rides.
- All existing paid vehicle prices reduced by at least 30%; free starter remains free. Stage and upgrade prices are unchanged.
- Optional offline Canyon soundtrack: Mammoth by congusbongus, CC BY 4.0 / OGA-BY 4.0. Procedural music remains the fallback.
- German and Russian localisations for all seven new rides.
- Android APK and AAB export presets.
- Unified GitHub Actions workflow to run tests, export both formats, retain artifacts and publish both to GitHub Releases on pushes to main.

## Preserved
- Existing two-wheel suspension architecture, stages, terrain generation, coin/fuel placement, upgrades, save format and delayed crash-results sequence.
- EN / DE / RU language selection, existing vehicle catalogue and procedural engine / effects / stage music.
- Original MIT licence notice and PVUL author credit.

## Verification state
- Build 003 has been merged into main via PR #2.
- GitHub Actions run 52569273710 completed successfully: 957 checks, 0 failed; APK and AAB exports both passed.
- Release v0.3.0-build-19 contains ridge-rush.apk and ridge-rush.aab (versionCode 1019).
- Physical-device testing has not been performed.
- Production Play signing is not configured for Ridge Rush. The Build 003 APK and AAB are debug-signed CI outputs; use the APK for direct testing, and do not upload this debug AAB to Google Play.

## Known limitations
- The cow and new novelty rides use the shared two-wheel physics solver with custom silhouettes; they are not articulated biological simulations.
- The Canyon track uses the Mammoth loop only when the optional audio asset is successfully fetched and imported; otherwise procedural music is used.
- Permanent Play signing requires the user's private release keystore and credentials to be added as repository secrets. The workflow never generates or publishes a replacement Play identity.
