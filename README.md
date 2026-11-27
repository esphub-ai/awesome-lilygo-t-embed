# Awesome LILYGO T-Embed

EspHub firmware projects for the [LILYGO T-Embed](https://lilygo.cc/products/t-embed) (`lilygo/t-embed`, ESP32-S3, 16 MiB Quad Flash, Octal PSRAM), built with ESP-IDF 5.5.4 and [EspHub SDK](https://github.com/esphub-ai/esphub-sdk).

Every project links `eh_agent` via CMake `FetchContent` at the tag pinned in `sdk.version` and publishes OTA-ready `app.bin` releases to [EspHub](https://esphub.ai) through the `/v1/projects` API.

## Projects

| Project | Description | EspHub Project ID |
|---|---|---|
| [`rgb-blink`](projects/rgb-blink) | Blink the onboard APA102 on data GPIO42 and clock GPIO45. | `26441953-c9cb-458c-9d2a-31cc98806585` |

## Layout

```text
awesome-lilygo-t-embed/
├── common/
│   ├── app/              # Shared ESP-IDF CMake template (FetchContent esphub-sdk)
│   │   └── main/include/ # Shared example helper headers (example_apa102.h, example_gpio.h)
│   └── partitions/       # 16 MiB EspHub partition table matching esp32s3-16mb
├── projects/
│   └── <slug>/
│       ├── project.json  # EspHub project UUID, name, description, boards, optional images
│       └── main.c        # Application entrypoint calling eh_agent_start()
├── scripts/
│   ├── build.py          # Build one or all projects and validate app.bin headers
│   ├── plan.mjs          # Incremental CI planner and shard splitter
│   ├── publish.mjs       # Sync metadata & publish releases via /v1/projects
│   └── validate.mjs      # Validate project manifests, entrypoints, and images
└── sdk.version           # Pinned esphub-ai/esphub-sdk git tag
```

## Build locally

With ESP-IDF v5.5.4 sourced (or inside `espressif/idf:v5.5.4`):

```bash
python3 scripts/build.py --board lilygo/t-embed --project rgb-blink --version 0.1.0 --out dist
python3 scripts/build.py --board lilygo/t-embed --all --version 0.1.0 --out dist
```

`CMakeLists.txt` automatically fetches `esphub-ai/esphub-sdk` at the tag in `sdk.version`. Set `EH_SDK_DIR=/path/to/eh_agent` to build against a local checkout.

## Publishing to EspHub

Configure the repository secret `ESPHUB_API_KEY` (your Clerk personal API key `ak_...`) in GitHub Actions. On merges to `main`, `v*` tags, or manual workflow dispatch:

1. `npm run validate` and `npm test` check all manifests and publishing logic.
2. Changed projects compile in `espressif/idf:v5.5.4` with `sccache`, verifying ESP32-S3 headers, `app_elf_sha256`, `EH_SDK_VERSION`, and the 8 MiB `app` slot limit.
3. `scripts/publish.mjs sync` updates project metadata and any preview images via `PUT /v1/projects/:id`.
4. `scripts/publish.mjs release` uploads `app.bin` to presigned R2 staging via `POST /v1/uploads` and creates an immutable release via `POST /v1/projects/:id/releases`.

To onboard a new project locally without an `id`, create `projects/<slug>/project.json` + `main.c` (or `main.cpp`) and run:

```bash
ESPHUB_API_KEY=ak_... node scripts/publish.mjs register --project <slug>
```
