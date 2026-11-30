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
| `rgb-blink` | T-Embed RGB Blink | `lilygo/t-embed` | `26441953-c9cb-458c-9d2a-31cc98806585` |
| `t-embed-plus-rgb-blink` | T-Embed-Plus RGB Blink | `lilygo/t-embed-plus` | `0178a05a-be69-482e-b9e7-cd6c95fbe914` |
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
