# Development Status

Project: Hill Racing Mix  
Publisher: PVUL  
Branch: `feature/animal-racing`

## Implemented in this cycle
- Removed the regularly spawned physical launch ramps from `main.gd`; the generated track is clear of those artificial blockers.
- Kept the existing terrain, pickups and original vehicle suspension solver.
- Expanded the garage catalog from 7 to 17 rides.
- Added ten new ride identities and silhouettes: fox, rocket buggy, kick scooter, skateboard, big-wheel bed, runner, tractor, snowmobile, mini tank and shopping cart.
- Added per-ride mass, inertia, wheel radius, wheelbase, suspension and drive tuning.
- Added automated tests for catalog coverage and each ride's supported two-wheel collision setup.

## Previous cycle retained
- Persistent EN / DE / RU language preference in `user://save.cfg`.
- Localized main menu, settings, garage, stage selection, HUD, pause and results UI.
- Bespoke buggy, exhaust smoke, terrain-coloured dirt spray and skid marks.
- Delayed crash sequence with helmet projectile and detached physics-driven front wheel.

## Verification status
- Code changes committed to `feature/animal-racing`.
- Automated checks and Android export are pending the GitHub Actions run for this cycle.
- No physical-device testing has been claimed.

## Known limitations / safe deferrals
- The runner currently uses the existing two-wheel suspension as a stable rolling base; it is a visual running character, not a fully articulated biped physics simulation.
- The separate rider wardrobe/character shop is not included in this APK cycle. It requires a dedicated saved selection model and replacing the hard-coded crash dummy in both seated and ejected states; implementing it as a quick UI-only toggle would show the wrong character after a crash.
- New rides share the proven two-wheel solver. A true one-wheel skateboard, tracked tank, ski-track snowmobile or leg-driven physics would require separate movement solvers and is intentionally not simulated by faking the current suspension.
