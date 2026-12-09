# NOTES – Mark's Takas Room

Source of truth for decisions and status. Update on every change.

## Identity
- App name: **Mark's Takas Room** · repo `marks-takas-room` (GitHub: gnotesamsung7-hue, public)
- Package name: `com.gnotesamsung7.markstakasroom` (changing it later = everyone must uninstall once and loses saved data)
- Version: `const VERSION` in `www/index.html` (now **1.0.0**). Bump on every delivered change. The build reads it from there.
- Download/QR link: `https://github.com/gnotesamsung7-hue/marks-takas-room/releases/latest/download/marks-takas-room.apk`

## Decisions (Dec 2026)
- Theme: **Lola's mystery bahay** — light, funny, family-friendly, Taglish story text, English buttons.
- Players: **co-op team, 1–4 phones**. Host phone decides the game state; others send actions.
- Stages: **Easy (Sala, 10 min, 5 hints)**, **Medium (Kusina, 15 min, 3 hints, split clues, −20 s wrong code)**, **Hard (Kwarto ni Lola, 20 min, 1 hint, split clues, −30 s wrong code, longer chain)**.
- AR placement: Mark chose "place on floor/table" + "camera recognises the surroundings (common Philippine setting)".
  - Built as **camera + gyroscope AR with object recognition**: clues attach to recognised real things and follow them when seen again.
  - **Not ARCore/WebXR plane detection.** Reason: WebXR does not run inside an APK WebView, and it cannot hand camera frames to the recogniser. This approach works on any Android phone with a gyroscope.
  - Recognition = TensorFlow.js **COCO-SSD lite** (sofa, chair, bed, TV, table, ref, sink, clock, cup, bottle, bowl, plant, microwave, oven, book, remote…) with Filipino names.
  - Filipino items COCO doesn't know (electric fan, rice cooker, walis tambo, kalendaryo, aparador, tabo, pinto) → **Teach the Camera**: MobileNet 0.25 features + nearest-neighbour, trained on the phone, saved in IndexedDB.
  - Fallback: **Find** list → **Place here** puts a clue where you aim.
- Co-op network: WebRTC data channel, offer/answer swapped by scanning QR codes (deflate + base64, ~550 chars). No STUN/TURN. Camera is opened before making codes so Android reveals real LAN addresses instead of mDNS names.
- Standard features: version on title ✓, share QR + printable card ✓, Wi-Fi/hotspot co-op ✓, ART_PROMPTS.md ✓, Sound Studio (MediaRecorder → IndexedDB, 10 events) ✓, USER_GUIDE.md ✓.

## Build
- GitHub Actions only (`.github/workflows/build.yml`): JDK 17, Android SDK, Gradle 8.9, AGP 8.5.2, minSdk 24, targetSdk 34.
- `scripts/get-models.sh` downloads the two models into `www/models/` on the runner (not committed). If that fails, the app tries online, then falls back to **Place here**.
- Signing secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`. Without them the build uses a temporary debug key (warning in the log).
- `setup-android@v3` must have `packages: 'platform-tools'`: its default also asks for the old `tools` package, which no longer exists (first build failed on 9 Dec 2026). AGP downloads platform 34 / build-tools itself.
- Release tag `build-<run number>`, asset `marks-takas-room.apk`, marked latest.
- Android wrapper: plain WebView + `WebViewAssetLoader` (https://appassets.androidplatform.net) so camera/mic work; Back button asks the game first (`window.__back`).

## Tested (headless Chromium, 8 Dec 2026)
- Title shows v1.0.0; no script errors.
- Easy, Medium, Hard all winnable; wrong-code penalty; auto-appearing door and box; time-up lose screen.
- Two-browser co-op: connect via codes, joiner enters game on start, split clues differ per phone, shared bag + hints sync.
- In-app share QR and printed card QR both decode to the latest-release link.

## Not tested yet
- Real phones, two-phone Wi-Fi/hotspot play, gyroscope feel, camera/mic on device.
- Recognition accuracy (models could not be downloaded in the build sandbox; they download on GitHub).
- The APK build itself until the first Actions run is green.

## Ideas / later
- Rejoin a dropped player mid-stage.
- More rooms (CR/banyo, garahe, bakuran), a stage editor.
- Shared anchors between phones (all phones see the clue on the same spot).
