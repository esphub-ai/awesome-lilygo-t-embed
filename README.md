# awesome-lilygo-t-embed

EspHub projects and firmware examples for the **LILYGO T-Embed** series (`lilygo/t-embed`, `lilygo/t-embed-plus`, `lilygo/t-embed-plus-v2`).

## Supported Boards

| Board ID | Model | SoC | Flash | PSRAM |
|---|---|---|---|---|
| `lilygo/t-embed` | LILYGO T-Embed | `esp32s3` | 16 MB (Quad) | Octal |
| `lilygo/t-embed-plus` | LILYGO T-Embed-Plus | `esp32s3` | 16 MB (Quad) | Octal |
| `lilygo/t-embed-plus-v2` | LILYGO T-Embed-Plus V2 | `esp32s3` | 16 MB (Quad) | Octal |

## Projects

| Slug | Name | Boards | EspHub Project ID |
|---|---|---|---|
| [lvgl-knob-demo](projects/lvgl-knob-demo) | T-Embed LVGL Knob Demo | `lilygo/t-embed` | `c970c252-7609-427c-b430-fb2d8176f6e1` |
| `t-embed-plus-v2-rgb-blink` | T-Embed-Plus V2 RGB Blink | `lilygo/t-embed-plus-v2` | `dd70f0b9-3d97-46d9-a2e1-94e7a886c892` |

## Local Validation & Build

```bash
npm run validate
npm test
python3 scripts/build.py --all --out dist
```

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `lilygo/t-embed-plus` | Side User Button |
| `lilygo/t-embed-plus-v2` | Side User Button |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
