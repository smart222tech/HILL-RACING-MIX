# Build Report

Date: 2026-12-26  
Project: Hill Racing Mix  
Publisher: PVUL  
Branch: `feature/animal-racing`

## Cycle contents
Removed the oversized generated ramps. Expanded the vehicle garage from 7 to 17 entries with ten new ride concepts and individual visual silhouettes / physics tuning. Preserved the existing two-wheel suspension solver and crash timing.

## Automated verification
- GitHub Actions test workflow: pending.
- Godot import and Android debug export: pending.
- Physical-device test: not performed.

## APK artifact
A new APK link and checksum will be added after the Android workflow completes successfully. The previous APK is not the build for this cycle.

## Deferred safely
A full rider-character shop (male/female models, clothing, purchases and matching crash ejection) is deferred. The current rider is created inside the vehicle spec and the ejection path builds a separate hard-coded dummy; changing only the garage UI would not correctly change the in-run and crash characters. The runner is currently a stylized running rider on the existing stable suspension base, not a new biped physics system.
