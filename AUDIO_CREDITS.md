# Ridge Rush audio asset credits

## Selected offline sound effects

Source: [SFXMint CC0 Sound Effects](https://huggingface.co/datasets/flreey/sfxmint-cc0-sound-effects), dataset license CC0-1.0.

The GitHub Actions test and Android build workflows download these selected MP3s into `game/audio/` before Godot import. The Android export bundles them for offline playback.

| File | Use |
|---|---|
| `casino-jackpot-chime-01.mp3` | Coin pickup, with pitch variation for chains |
| `angelic-choir-01.mp3` | Fuel pickup |
| `car-on-gravel-01.mp3` | Crash and heavy-landing texture |

The existing synthesized engine, stage music, landing layers, audio buses, mute controls and fallback sound bank remain in place. If an external asset is missing, the original synthesized sound is used.
