# Development Status

Project: Hill Racing Mix  
Publisher: PVUL  
Branch: `feature/animal-racing`

## Implemented
- Persistent EN / DE / RU language preference in `user://save.cfg`.
- Localized main menu, settings, garage, stage selection, HUD, pause and results UI.
- Bespoke BuggySpec with its own chassis geometry, wheel layout, suspension and drive parameters.
- New Canyon stage and coloured Meadow/Canyon palettes.
- Collidable launch ramps at regular intervals.
- Exhaust smoke, terrain-coloured dirt spray and persistent skid marks.
- Crash ejection with helmet projectile and detached physics-driven front wheel.
- Save regression test for language persistence.

## Verification
- Godot 4.7.2 import completed successfully.
- Automated project test suite passed on commit `a411844`.
- Audio check passed.
- Android debug export completed successfully.
- APK artifact `hill-racing-mix-debug-apk` uploaded from run `51844414755` (28,797,752 bytes).

## Known limitations
- Translation coverage for some descriptive text and minor labels still needs a final review.
- Crash debris currently focuses on the helmet and one detached wheel; doors and glass are not yet separate rigid bodies.
- More obstacle variants and richer stage-specific particles remain on the roadmap.
- Physical-device playtesting is still required for final feel/performance validation.
