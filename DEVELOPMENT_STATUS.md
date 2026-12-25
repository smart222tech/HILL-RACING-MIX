# Development Status

Project: Hill Racing Mix  
Publisher: PVUL  
Branch: `feature/animal-racing`

## Implemented
- Persistent language setting in `user://save.cfg`.
- Runtime translations for core menu and run UI.
- Custom BuggySpec with its own chassis geometry, wheel positions and suspension/drive parameters.
- Canyon stage data and coloured Meadow/Canyon palettes.
- Launch ramp obstacle with collision and visual geometry.
- Exhaust smoke, wheel dust, ejected helmet and detached front wheel.
- Save regression test for selected language.

## Verification
- CI test passed on commit `e75a622` before the final duplicate-key correction.
- A later test run caught duplicate `Canyon` dictionary keys in LocaleManager; fixed in commit `77aa78d`.
- CI test and Android export for `77aa78d` are queued. APK is not considered ready until both current checks pass and the artifact is verified.

## Known limitations
- Translation coverage for some descriptive text and minor labels remains incomplete.
- Crash debris currently focuses on the helmet and one detached wheel; doors and glass are not yet separate rigid bodies.
- Persistent skid marks are still planned.
