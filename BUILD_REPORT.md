# Build Report

Date: 2026-12-26  
Project: Ridge Rush  
Creator: Pavel / PVUL  
Branch: `feature/animal-racing`

## Cycle changes
- Rebranded app to Ridge Rush; Android ID `com.pvul.ridgerush`; launcher label `Ridge Rush`; version 0.2 (build 2).
- Added PVUL creator credit and original MIT-base attribution on the home screen.
- Added a PVUL mark to the game icon.
- Redesigned Runner as Wheelman with a wide, low two-wheel layout; hands reach the front wheel and legs brace the rear wheel. Enlarged the collision hull to improve coin pickup.
- Changed Fox Runner to a visible four-legged running silhouette with hidden physical wheels for reliable terrain contact.
- Added Turbo Bathtub, UFO, Sofa Racer, Dino Trike and Giant Sneaker. Garage total: 22 vehicles.
- Bundled the original MIT license notice in the Android export and retained the root LICENSE file.

## Automated verification
- GitHub Actions test workflow: **passed** — 733 checks, 0 failed.
- Godot import and Android workflow tests: **passed**.
- Android debug APK export: **passed**.
- Physical Android testing: not performed. Wheelman coin pickup and Fox appearance still require in-game confirmation on a device.

## Android artifact
- Workflow run: [51849108811](https://github.com/smart222tech/HILL-RACING-MIX/actions/runs/51849108811)
- Artifact: `hill-racing-mix-debug-apk`
- Artifact ID: `17873675436`
- Size: 28,828,773 bytes
- SHA-256: `3b772a0bbcd7194f365fcc3491150e9a3e98b563d8209c20b864cf24576fedff`
- Retention ends: 2027-01-24

## License / distribution
- Original MIT LICENSE remains unchanged at repository root.
- A bundled `game/credits.txt` preserves the original MIT notice in the exported application.
- PVUL branding and new modifications are credited separately; the original author is not removed.
- MIT permits commercial distribution and modification provided its copyright and license notice are retained. Google Play approval is separate and depends on all store policies and rights to every asset.

## Deferred / next
- Build a separate male/female rider wardrobe and shop, including matching crash-ejection appearance.
- Validate Wheelman coin collection and the Fox running silhouette on a physical Android device.
- Complete Google Play release preparation: privacy policy, target API, store assets, content rating, data-safety declarations and final IP review.
