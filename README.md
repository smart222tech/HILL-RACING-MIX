# RIDGE RUSH

**RIDGE RUSH** is an offline 2D hill-climb racer for Android, built with Godot 4.7 and GDScript. The visual style resembles colourful pen drawings on notebook paper, while the vehicles use a shared two-wheel suspension solver and per-ride physics tuning.

- Android application ID: com.pvul.ridgerush
- Publisher / creator credit: Pavel • PVUL
- Languages: English, Deutsch, Русский
- Five stages: Meadow, Desert, Canyon, Arctic and Moon
- 29 selectable rides, from ordinary cars to animals and absurd household objects
- Coins, upgrades, saved progress, engine sound, effects and offline music
- No account, network connection or online service is required during gameplay
- Privacy policy is available in Settings and at [PRIVACY_POLICY.md](PRIVACY_POLICY.md)

## Driving

Hold the right half of the screen for gas and the left half for brake and reverse. In the air, the same controls rotate the vehicle. Android Back, Escape or the pause button opens the pause menu. Collected coins are retained when a run is quit.

The suspension uses two independent wheel bodies with spring/damper forces applied at 120 physics ticks per second. Every vehicle has its own mass, wheelbase, suspension, grip and drive torque while retaining the proven shared contact solver.

## Garage

The garage currently contains 29 rides:

| Ride | Price | Ride | Price |
|---|---:|---|---:|
| Hatchback | Free | 4x4 Pickup | 770 |
| Buggy | 1,220 | Monster Truck | 1,540 |
| Supercar | 2,450 | Horse | 450 |
| Ostrich | 590 | Fox Runner | 840 |
| Rocket Buggy | 2,940 | Kick Scooter | 660 |
| Skateboard | 490 | Big Wheel Bed | 1,260 |
| Wheelman | 350 | Tractor | 1,820 |
| Snowmobile | 1,610 | Mini Tank | 3,640 |
| Shopping Cart | 280 | Turbo Bathtub | 770 |
| UFO | 2,380 | Sofa Racer | 1,190 |
| Dino Trike | 2,030 | Giant Sneaker | 630 |
| Cow | 630 | Roller Skates | 560 |
| Rubber Duck | 490 | Office Chair | 770 |
| Pogo Stick | 700 | Wheelbarrow Racer | 630 |
| Fridge on Wheels | 840 | | |

All existing vehicle purchase prices were reduced by at least 30% for this cycle. Stage prices and upgrade progression are unchanged.

## Sound and music

The engine sound responds to wheel speed and throttle. The game also synthesises effects for coins, fuel, landings, crashes, tricks and UI actions. Stage-specific procedural music remains available. The Canyon stage additionally uses the optional offline industrial-rock loop **Mammoth** by congusbongus. If that file is unavailable, the procedural Canyon groove is used automatically.

Music can be enabled or disabled in Settings. All audio is bundled locally; gameplay does not stream music from the internet.

## Build and test

Requirements: Godot 4.7.2 standard build, Java 17 and Android SDK.

Run the project test suite with: ./build.sh test

The GitHub Actions workflow .github/workflows/release-android.yml runs project and audio tests, targets Android 16 (API 36), exports a debug APK, and exports an AAB. When the four permanent upload-key secrets are configured, the AAB is signed with the RIDGE RUSH upload key and is suitable for Play App Signing upload. Without those secrets, the AAB is debug-signed for CI verification only.

- ridge-rush.apk — debug APK for direct device testing
- ridge-rush.aab — upload-key-signed Play App Bundle when signing secrets are present

[Open the latest APK and AAB release](https://github.com/smart222tech/RIDGE-RUSH/releases/latest). Build 004 targets version 0.3.1; run 36 exported APK/AAB with versionCode 1036 and target API 36. The current AAB is debug-signed until the four upload-key secrets are added; do not upload it to Google Play. Workflow artifacts are retained for 30 days when GitHub artifact storage is available.

**Play signing:** create the four repository Actions secrets documented in [PLAY_STORE_RELEASE.md](PLAY_STORE_RELEASE.md). Never commit the keystore or passwords to the repository.

## Credits and licences

- Original project base: Hill Game by saifcs50-cs50, MIT License. The original notice is preserved in LICENSE and game/credits.txt.
- Music: **Mammoth**, by congusbongus, CC BY 4.0 / OGA-BY 4.0. Original source: https://opengameart.org/content/mammoth. The track is listed in the Hugging Face OpenGameArt Mixed Licenses dataset: https://huggingface.co/datasets/nyuuzyou/OpenGameArt-Mixed-Licenses. Used as an optional Canyon loop; if needed, the tracker source is converted to OGG Vorbis for runtime compatibility without creative edits.
- Fonts and their individual licence files are kept in game/fonts/.
- Godot Engine is distributed under the MIT licence.

See AUDIO_CREDITS.md for the soundtrack attribution and game/credits.txt for in-app credits.
