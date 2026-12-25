# Build Report

Date: 2026-12-25  
Project: Hill Racing Mix  
Publisher: PVUL  
Branch: `feature/animal-racing`

## Cycle contents
Persistent EN / DE / RU preference; localized menu and run UI; bespoke off-road buggy; exhaust smoke; crash helmet and detached wheel; physical launch ramps; new Canyon stage; coloured Meadow environment.

## CI results
- Godot 4.7.2 test workflow passed on intermediate commit `e75a622`.
- Commit `3f93411` failed because LocaleManager contained duplicate `Canyon` keys. This was corrected in `77aa78d`.
- Current test and Android export runs for `77aa78d` are queued. Final status remains pending until they finish.

## APK
Not yet released from this cycle. Do not distribute an earlier artifact as the current build.

## Next actions
Check the latest CI runs, resolve any parser/test/export failures, verify the generated APK artifact, then update this report with the exact successful commit and artifact.
