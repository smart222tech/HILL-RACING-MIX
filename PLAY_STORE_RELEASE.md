# RIDGE RUSH — Google Play Internal Testing Package

Updated: 29 December 2026  
App title: **RIDGE RUSH**  
Package: **com.pvul.ridgerush**  
Version target: **0.3.1**  
Target SDK: **36 (Android 16)**  
Track recommendation: **Internal testing first**

## 1. Play Console listing details

- App name: RIDGE RUSH
- Default language: English (US)
- App type: Game
- Category: Racing
- Price: Free
- Contains ads: No
- In-app purchases: No
- Developer contact: paulsengel22@gmail.com
- Privacy policy: https://raw.githubusercontent.com/smart222tech/RIDGE-RUSH/main/PRIVACY_POLICY.md
- Package name: com.pvul.ridgerush (must remain unchanged)

### Short description

English:
Race wild hills, collect coins and unlock 29 bizarre rides!

German:
Fahre wilde Hügel, sammle Münzen und schalte 29 verrückte Fahrzeuge frei!

Russian:
Покоряй холмы, собирай монеты и открывай 29 необычных машин!

### Full description (English)

Take on RIDGE RUSH, a colourful offline hill-climb racing game!

Drive across five stages — Meadow, Desert, Canyon, Arctic and Moon. Collect coins, unlock vehicles, improve your ride and see how far you can travel across the hills.

**29 rides to unlock**
Choose from cars, trucks, a horse, a cow, roller skates, a rocket buggy, a UFO, a bathtub, a sofa racer and other unusual machines.

**Make every run count**
Collect coins during each run, unlock new rides and upgrade vehicle performance.

**Five different stages**
Explore colourful environments with different terrain and stage-specific music.

**Simple touch controls**
Use the right side of the screen to accelerate and the left side to brake or reverse. In the air, the controls help rotate your vehicle.

**Play offline**
No account or network connection is required for gameplay. Progress and settings are stored locally on your device.

RIDGE RUSH is an independent game created by Pavel and published under the PVUL brand.

### Release notes — English

RIDGE RUSH 0.3.1 test build:
- Android 16 / API 36 compatibility target.
- 29 selectable rides.
- More accessible vehicle prices.
- Five stages, local music and sound effects.
- Privacy policy accessible from Settings.
- This is a pre-release test version. Please report crashes, control issues, physics problems and missing audio.

## 2. Data safety and content declarations — verify in Play Console

The current project is designed as an offline single-player game and contains no account system, advertising SDK, analytics SDK, or in-app purchases. The intended Data safety declaration is:
- No data collected.
- No data shared with third parties.
- No account creation.
- No advertising.
- Local game progress and settings remain on the device.

Recheck the final dependency and manifest scan before submitting declarations. If any SDK, permission or network feature is added later, update the policy and Data safety answers.

Content rating questionnaire:
- Describe it as a racing game with stylised vehicle crashes.
- No real-world violence, blood, gambling, sexual content, user-generated content, chat or location sharing is intended.
- Answer every questionnaire item based on the actual build and Play Console wording; do not assume a rating before completing it.

## 3. Permanent upload key

A dedicated upload keystore has been generated for RIDGE RUSH.

- Keystore file: ridge-rush-upload.jks (download from this conversation's generated files)
- Alias: pvul-ridge-rush-upload
- Certificate SHA-256: 52:2F:79:EF:B8:72:10:BC:D4:3E:BD:AB:DD:F0:7B:0E:93:3C:9F:41:28:94:B9:7C:89:05:24:BB:8E:00:46:64
- Key validity: 29 Dec 2026 through 16 May 2054

Create these four GitHub Actions repository secrets in Settings → Secrets and variables → Actions:
1. ANDROID_UPLOAD_KEYSTORE_BASE64 — entire one-line content of ridge-rush-upload.base64.txt
2. ANDROID_UPLOAD_KEYSTORE_PASSWORD — value in github-secrets.txt
3. ANDROID_UPLOAD_KEY_ALIAS — pvul-ridge-rush-upload
4. ANDROID_UPLOAD_KEY_PASSWORD — value in github-secrets.txt

Do not commit the keystore, base64 string, or passwords to Git. Keep a secure backup of the JKS and passwords in a password manager. The upload key is required for future Play updates.

After adding all four secrets, run the workflow **Build and Release Android** once more. Confirm that the release notes say the AAB is upload-signed, then download ridge-rush.aab from the new GitHub Release. Do not upload any release labelled "debug-signed CI build only".

## Current CI release

Build 004 is available at https://github.com/smart222tech/RIDGE-RUSH/releases/tag/v0.3.1-play-build-36. It contains version 0.3.1 / versionCode 1036, package com.pvul.ridgerush and targets API 36. **This release's AAB is debug-signed because repository signing secrets are not yet configured; do not upload it to Play.** The APK is available for direct device smoke testing.

## 5. First internal test — Play Console

1. Open Google Play Console and select or create the RIDGE RUSH app.
2. Confirm package name com.pvul.ridgerush. Once the first artifact is uploaded, Play fixes this package name.
3. Open Test and release → Testing → Internal testing.
4. Create an internal test release.
5. Upload the upload-key-signed ridge-rush.aab.
6. If this is the first upload, complete Play App Signing enrollment. Google Play will generate and manage the app signing key; the JKS above is the upload key.
7. Add tester email addresses or a tester email list.
8. Add feedback email paulsengel22@gmail.com.
9. Review and save the release, then roll it out to internal testing.
10. Copy the opt-in link and share it with testers.

Internal testing supports up to 100 testers and is the recommended first distribution track. A first-time release can be distributed before the full store listing is complete.

## 6. Before moving to closed testing / production

- Complete the store listing and upload final screenshots and a 512 × 512 app icon.
- Complete content rating, target audience, app access and Data safety declarations.
- Verify the privacy policy URL is public and opens correctly.
- Test installation, launch, gameplay, audio, purchases (none), offline behaviour and crash recovery on real devices.
- For personal developer accounts subject to Google's newer testing rule, complete the required closed test (12 opted-in testers for 14 continuous days) before applying for production access.

## 7. Important build distinction

The current Build 003 AAB is debug-signed and is **not** suitable for Play Console. Build 004 will create a Play-upload-signed AAB only after all four GitHub Actions secrets have been added. The APK remains debug-signed for direct device installation.
