# awesome-lilygo-t-embed

EspHub projects and firmware examples for the **LILYGO T-Embed** series (`lilygo/t-embed`, `lilygo/t-embed-plus`, `lilygo/t-embed-plus-v2`).

## On EspHub

[EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex, and Cursor MCP tools to build, wirelessly OTA-flash, roll back, and remotely access ESP32 boards. The projects in this repository are published to the EspHub catalog and can be installed over the air.

- **Board pages:** [LILYGO T-Embed](https://esphub.ai/boards/lilygo/t-embed) · [LILYGO T-Embed-Plus](https://esphub.ai/boards/lilygo/t-embed-plus) · [LILYGO T-Embed-Plus V2](https://esphub.ai/boards/lilygo/t-embed-plus-v2)
- **Project pages:** [T-Embed LVGL Knob Demo](https://esphub.ai/projects/t-embed-lvgl-knob-demo)
- **Compare:** [ESP32-S3 boards with display](https://esphub.ai/boards/best/esp32-s3-display) · [ESP32 boards for voice & AI assistants](https://esphub.ai/boards/best/esp32-voice-ai) · [Battery-powered ESP32 boards](https://esphub.ai/boards/best/esp32-battery) · [Wi-Fi 6 / Thread / Zigbee boards](https://esphub.ai/boards/best/esp32-wifi6-thread)
- **Browse:** [All LILYGO boards](https://esphub.ai/boards/lilygo) · [All ESP32 boards](https://esphub.ai/boards) · [All projects](https://esphub.ai/projects)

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
