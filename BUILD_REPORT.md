# Build Report

Date: 2026-12-29  
Project: RIDGE RUSH  
Version: 0.3.1 / Build 004  
Creator: Pavel / PVUL  
Repository: smart222tech/RIDGE-RUSH  
Branch: main  
Package: com.pvul.ridgerush

## 1. Completed changes
- Raised the Android App Bundle target SDK to Android 16 / API 36.
- Set app version 0.3.1; CI run 36 generated versionCode 1036.
- Generated a dedicated permanent RIDGE RUSH upload keystore.
- Added conditional release signing to GitHub Actions, controlled by four repository secrets.
- Added a public privacy policy and a localized Settings link in English, German and Russian.
- Prepared Play Console listing copy, Data safety notes, content-rating guidance and internal-test instructions in PLAY_STORE_RELEASE.md.

## 2. New features
- Players can open the privacy policy from Settings; Android launches the public policy page in the browser.
- GitHub Actions can now produce an upload-key-signed AAB when all four upload-key secrets are configured.
- The release workflow clearly labels an AAB as CI-only when permanent upload signing is not configured.

## 3. Bug fixes and compliance improvements
- Corrected invalid YAML quoting in the Android workflow; workflow now parses and executes.
- APK export validates the package name using Android build-tools.
- AAB export is verified with jarsigner.
- Target API raised from 35 to 36 to meet Google Play's requirement for new apps and app updates from 31 August 2026.
- The privacy policy accurately describes the offline, local-save, no-account game model based on the current project.

## 4. Visual and gameplay improvements
- No gameplay physics or vehicle changes in this release-preparation cycle.
- Existing garage of 29 rides, five stages, music, controls and saved progression preserved.
- Privacy policy entry follows the existing Settings visual style and uses localized text.

## 5. Technical improvements
- CI installs Android SDK platform 36 and build-tools 36.0.0.
- Godot 4.7.2 import, project tests and audio test run before Android export.
- Permanent upload key alias: pvul-ridge-rush-upload.
- Upload certificate SHA-256: 52:2F:79:EF:B8:72:10:BC:D4:3E:BD:AB:DD:F0:7B:0E:93:3C:9F:41:28:94:B9:7C:89:05:24:BB:8E:00:46:64.
- Secret names and setup instructions are documented in PLAY_STORE_RELEASE.md. The JKS and passwords are not stored in Git.

## 6. Build status
- GitHub Actions run: **52574898125 — success** (workflow run 36).
- Separate regression workflow: **success**.
- Regression tests: **957 checks, 0 failed**.
- APK: **33,766,665 bytes**; exported successfully and debug-signed.
- AAB: **33,672,788 bytes**; exported successfully and debug-signed.
- Package: **com.pvul.ridgerush**.
- APK manifest: versionName **0.3.1**, versionCode **1036**, compileSdk **36**, platformBuildVersion **36**.
- GitHub Release: https://github.com/smart222tech/RIDGE-RUSH/releases/tag/v0.3.1-play-build-36
- APK SHA-256: c53e8cb90daad8983ec11fd97d05807aaf0b4b0b3d13760f1abc58a0f4437caf
- AAB SHA-256: 884ca2823ed71c0060a0e42bfca7e32ab48663560d58d698539e1c345283a06b
- **Important:** all four GitHub Actions signing secrets were absent during this run. The AAB is debug-signed and **must not be uploaded to Google Play**. The generated upload keystore has not yet been added to GitHub Secrets.
- Physical-device testing: not performed.

## 7. What to improve next
- **High:** Add the four upload-key secrets, rerun CI, and verify an upload-key-signed AAB.
- **High:** Upload the signed AAB to Google Play Internal testing and install it through the Play opt-in link.
- **High:** Test on a physical Android device: startup, touch controls, all rides, coin pickup, audio, pause/resume and crash recovery.
- **Medium:** Add the final 512 × 512 store icon and phone screenshots before expanding beyond internal testing.
- **Medium:** Complete Play Console Data safety and content-rating questionnaires against the exact release.
- **Low:** Continue vehicle and character polish after test feedback.

## 8. Long-term roadmap
- Internal test, then closed test and production preparation.
- Preserve the same upload keystore for all future updates.
- Complete listing graphics, store localisation and policy declarations.
- Add male/female rider selection and a clothing shop.
- Expand stage ambience and cosmetic vehicle variants.

## 9. Recommended next build
Build 005 should be a signing-and-release verification cycle: add the four repository secrets, rerun the Android workflow, confirm the AAB uses the permanent upload certificate, then upload it to Internal testing. Do not change the package name or replace the upload keystore.
