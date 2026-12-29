# Build Report

Date: 2026-12-29  
Project: RIDGE RUSH  
Version target: 0.3.0 / Build 003  
Creator: Pavel / PVUL  
Repository: smart222tech/RIDGE-RUSH  
Branch: feature/animal-racing

## 1. Completed changes
- Set game title and Android launcher label to RIDGE RUSH.
- Expanded the garage from 22 to 29 rides.
- Added seven custom rides: Cow, Roller Skates, Rubber Duck, Office Chair, Pogo Stick, Wheelbarrow Racer and Fridge on Wheels.
- Reduced all existing paid vehicle prices by at least 30%.
- Added optional offline Canyon music: Mammoth by congusbongus.
- Localised the new ride names in German and Russian.
- Added AAB export preset and automated APK/AAB GitHub Release workflow.

## 2. New features
- Seven additional selectable rides with custom body art and ride-specific physics parameters.
- Canyon music selects the bundled OGG theme when available; the existing procedural Canyon groove is retained as a fallback.
- GitHub Actions is configured to create a release with both Android files after successful build on main.

## 3. Bug fixes and safeguards
- New ride IDs are routed through the vehicle spec factory.
- Regression tests cover the 29-ride garage, required ride IDs, spec construction and the reduced purchase-price table.
- Music loading is optional and guarded; missing audio does not block the procedural music path.

## 4. Visual and gameplay improvements
- Distinct cow, skates, duck, office chair, pogo stick, wheelbarrow and fridge silhouettes.
- New rides keep the common suspension solver to reduce the risk of introducing a second unstable physics architecture.
- More accessible garage prices.

## 5. Technical improvements
- Android AAB preset uses Godot's Gradle export path.
- New workflow installs Godot 4.7.2 templates, Android SDK and Java 17, runs tests, exports APK and AAB, uploads build artifacts and creates a GitHub Release on main.
- CI version code is generated uniquely per workflow run.
- Music attribution and licence details are documented in AUDIO_CREDITS.md and the in-app credits file.

## 6. Build status
- Source commits: present on feature/animal-racing.
- GitHub Actions test run on the merged Build 003 source: passed; 957 checks, 0 failed.
- Soundtrack download/import, Godot tests and debug APK export: passed in CI.
- AAB export: corrected preset indexing; next CI run will verify the App Bundle.
- GitHub Release publication: pending until both APK and AAB export successfully.
- APK: not yet verified.
- AAB: not yet verified.
- Device test: not performed.
- Signing: debug CI signing only; a permanent release keystore is required for Play production.

## 7. What to improve next
- **High:** Verify the first APK and AAB workflow run, including Gradle AAB export.
- **High:** Install the APK on an Android device and check the new ride silhouettes, physics and coin pickup.
- **Medium:** Listen to the Canyon soundtrack and tune its level / loop point.
- **Medium:** Configure the permanent Play release keystore through GitHub Actions secrets.
- **Medium:** Implement male/female rider selection and a clothing shop with matching crash-ejection visuals.

## 8. Long-term roadmap
- Additional themed vehicle packs and unlockable cosmetics.
- Shared player-character model for garage, gameplay and crash ejection.
- Google Play production readiness and signed release pipeline.
- More stage ambience and polish without artificial track blockers.

## 9. Recommended next build
Build 004 should focus on CI verification and device-quality polish: resolve any APK/AAB export errors, verify the release asset upload, test all seven new rides on-device, and adjust the Canyon soundtrack after listening.
