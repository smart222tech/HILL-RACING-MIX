# Build Report

Date: 2026-12-29  
Project: RIDGE RUSH  
Version: 0.3.0 / Build 003  
Creator: Pavel / PVUL  
Repository: smart222tech/RIDGE-RUSH  
Branch: main

## 1. Completed changes
- Set the exact game and Android launcher title to RIDGE RUSH.
- Expanded the garage from 22 to 29 rides.
- Added Cow, Roller Skates, Rubber Duck, Office Chair, Pogo Stick, Wheelbarrow Racer and Fridge on Wheels.
- Reduced every existing paid vehicle price by at least 30%; the free starter, stage prices and upgrade prices were left unchanged.
- Added the optional Mammoth Canyon soundtrack from the Hugging Face OpenGameArt metadata catalogue.
- Added German and Russian localisations for all seven new rides.
- Added Android App Bundle export and automatic APK/AAB publishing to GitHub Releases.

## 2. New features
- Seven additional selectable rides with custom silhouettes and ride-specific physics tuning.
- Canyon uses the bundled OGG soundtrack when available; the existing procedural Canyon music remains the fallback.
- Main-branch pushes automatically run tests, export APK + AAB and publish both files to a versioned GitHub Release.

## 3. Bug fixes and safeguards
- New ride IDs are routed through the vehicle spec factory.
- Regression tests cover the 29-ride garage, required ride IDs, physics-spec construction and the reduced purchase-price table.
- Optional music loading is guarded so a missing audio asset does not break the procedural music path.
- The AAB preset was corrected to use the proper preset section, install the Android Gradle template and meet Godot 4.7's minimum SDK requirement.

## 4. Visual and gameplay improvements
- Added distinct silhouettes for a cow, roller skates, rubber duck, office chair, pogo stick, wheelbarrow and wheeled fridge.
- The new rides retain the shared two-wheel suspension solver to avoid introducing a second unstable physics architecture.
- The garage economy is more accessible after the price reduction.

## 5. Technical improvements
- Android project and launcher label are RIDGE RUSH; application ID remains com.pvul.ridgerush.
- Added a Gradle-based Android AAB preset.
- Unified GitHub Actions workflow installs Godot 4.7.2, Android SDK and Java 17, fetches the licensed soundtrack, runs tests, exports APK/AAB and publishes both files.
- CI assigns a unique Android versionCode per run.
- Artifact upload is non-blocking so GitHub Actions storage limits do not prevent Release asset publishing.
- Audio attribution is recorded in AUDIO_CREDITS.md and game/credits.txt.

## 6. Build status
- GitHub Actions run: **52569273710 — success** (Build 19).
- Regression tests: **957 checks, 0 failed**.
- APK: **33,766,665 bytes**; exported and signed with the temporary CI debug key.
- AAB: **33,672,327 bytes**; exported and signed with the temporary CI debug key.
- Android version: **0.3.0**, versionCode **1019**.
- GitHub Release: https://github.com/smart222tech/RIDGE-RUSH/releases/tag/v0.3.0-build-19
- APK SHA-256: 12c3cde6f00dac45d753224c799f767792e6e413224e362ef3f067d2e94e2f59
- AAB SHA-256: c324f963d7b15516a3bc2b4a928c15ac4fec1f6f96bad500ae082fe712f1f845
- Physical-device testing: not performed.
- Play Store signing: not configured for RIDGE RUSH. The CI AAB is debug-signed and must not be uploaded as a production Play release.

## 7. What to improve next
- **High:** Install the APK on an Android device and verify all seven new rides, handling, coin pickup and crashes.
- **High:** Listen to the Mammoth Canyon loop in-game and adjust its mix or loop point if needed.
- **Medium:** Configure the permanent Play upload keystore as GitHub Actions secrets before a production Play release.
- **Medium:** Implement male/female rider selection and a clothing shop, keeping the rider appearance consistent during crash ejection.
- **Low:** Add more stage ambience and cosmetic ride variants.

## 8. Long-term roadmap
- Additional themed vehicle packs and unlockable cosmetics.
- Shared player-character model for garage, gameplay and crash ejection.
- Google Play production readiness and signed release pipeline.
- More stage ambience and visual polish without artificial track blockers.

## 9. Recommended next build
Build 004 should focus on physical-device QA: test all seven new rides, confirm coin pickup and stable suspension on uneven terrain, listen to the Canyon soundtrack, and fix any gameplay issues found before adding more features.
