# Changelog

## RIDGE RUSH 0.3.1 — Build 004 — 2026-12-29

- Raise the Google Play target SDK to Android 16 / API 36.
- Generate a permanent RIDGE RUSH upload keystore and document its certificate fingerprint and secure GitHub Actions secret setup.
- Extend the Android workflow to export an upload-key-signed AAB when the four signing secrets are configured; otherwise label the debug-signed AAB as CI-only.
- Add a privacy policy and a localized in-game Settings link (EN / DE / RU).
- Prepare Google Play internal-testing metadata, release notes and checklist.


## RIDGE RUSH 0.3.0 — Build 003 — 2026-12-29

- Set the exact game and Android launcher title to RIDGE RUSH.
- Expanded the garage from 22 to 29 rides: Cow, Roller Skates, Rubber Duck, Office Chair, Pogo Stick, Wheelbarrow Racer and Fridge on Wheels.
- Added individual silhouettes and ride-specific physics tuning for the seven new options while keeping the existing suspension solver.
- Reduced every existing non-free vehicle purchase price by at least 30%; stage and upgrade prices were not changed.
- Added an optional offline Canyon soundtrack, Mammoth by congusbongus (CC BY 4.0 / OGA-BY 4.0), with procedural music as the fallback.
- Added German and Russian names for the new rides.
- Added an Android App Bundle export preset and a unified workflow that tests, exports APK + AAB, stores artifacts and publishes both files to GitHub Releases on the default branch.
- Verified Build 19: 957 regression checks passed; APK (33.77 MB) and AAB (33.67 MB) published in release v0.3.0-build-19.

## RIDGE RUSH 0.2 — Build 002

- Set the game title to Ridge Rush (PVUL remains publisher credit only); Android application ID is now com.pvul.ridgerush.
- Added main-menu credits for Pavel / PVUL and explicit attribution to the original MIT base by saifcs50-cs50.
- Redesigned Runner as Wheelman and changed Fox Runner to a visible four-legged silhouette.
- Added Turbo Bathtub, UFO, Sofa Racer, Dino Trike and Giant Sneaker. Garage total: 22.
- Bundled the original MIT license notice in the Android export.

## PVUL gameplay cycle — 2026-12-26

- Removed automatically spawned launch ramps from the run track.
- Expanded the garage from 7 to 17 rides with ten new silhouettes.
- Added individual visual silhouettes and physics tuning while retaining the existing two-wheel suspension solver.
