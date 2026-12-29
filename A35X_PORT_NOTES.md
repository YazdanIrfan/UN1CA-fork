# UN1CA-A35x: Galaxy A35 5G Base → Galaxy A34 5G Port

This standalone repository ports the **Galaxy A35 5G (`a35x` / `SM-A356B`, Exynos 1380 `s5e8835`)** One UI firmware directly to the **Galaxy A34 5G (`a34x` / `SM-A346B`, MediaTek Dimensity 1080 `mt6877v`)**, keeping your original `UN1CA` repository on `main` completely untouched.

No A72 (`a72q`) configs or targets are included.

## Architecture (following Fede2782 & Salvo's UN1CA design)

- **`SOURCE_FIRMWARE`**: `SM-A356B/EUX/...` (Galaxy A35 5G — Exynos `essi` system image, future-proofed through Android 18)
- **`SOURCE_EXTRA_FIRMWARES`**: `SM-A346B/EUX/351648447351835` (Galaxy A34 5G — MediaTek donor for `system_ext`, `system/bin`, `lib`/`lib64`, `init`, `vintf`, `public.libraries`, MTK frameworks & classpaths)
- **MediaTek Compatibility Module (`unica/configs/mssi/`)**: Re-enabled (removed `disable`) using Fede2782's `MediaTek-ify` module to convert the A35 Exynos system image into a MediaTek-compatible system image for A34.
- **Target (`target/a34x/`)**: Preserves all existing A34 5G patches, mods, and flagship/Galaxy AI features.

## Reference Remotes

- `salvo`: `https://github.com/salvogiangri/UN1CA.git`
- `upstream`: `https://github.com/Fede2782/UN1CA.git` (`a34x-support-stable` has the original `MediaTek-ify` implementation)
- `rezoss`: `https://github.com/Rezoss-Reza/UN1CA.git`

## First-Build Checklist (Things to Verify on Real Firmware)

1. **`SOURCE_FIRMWARE` IMEI**: `mssi.sh` uses `SM-A356B/EUX/358073681234562`. If `download_fw.sh` fails to fetch from Samsung FUS, replace the trailing 15-digit IMEI with a valid `SM-A356B` IMEI (Luhn-valid).
2. **`unica/configs/mssi/customize.sh` libs**: Lines pulling `VEX_LIBS`, `libsec_camerax_util_jni.camera.samsung.so`, and camera/AI libs from `$SOURCE_FIRMWARE` were originally written against S22 (`r0s`). Verify every listed `.so` exists in `SM-A356B`'s `system/lib64/` and `system/lib/` on the first build and trim/adjust any missing ones.
3. **`unica/configs/mssi.sh` product features**: Double-check `SOURCE_AUDIO_CONFIG_RECORDALIVE_LIB_VERSION`, `SOURCE_DVFSAPP_CONFIG_SSRM_POLICY_FILENAME`, and `SOURCE_WLAN_*` flags against extracted `SM-A356B` `floating_feature.xml` and `build.prop`.
4. **Target A34x patches**: Verify `target/a34x/patches/camera` and `target/a34x/patches/edge_lighting` against A35's `SamsungCamera` and `SystemUI` APK versions (smali/resource offsets may differ from stock A34 APKs).
5. **Android 17/18 upgrades**: Bump `SOURCE_PLATFORM_SDK_VERSION` in `unica/configs/mssi.sh` when switching to Android 17 (SDK 37) / Android 18 (SDK 38).

## Pushing to a New GitHub Repository

1. Create a new empty repository on GitHub (e.g. `YazdanIrfan/UN1CA-A35x`).
2. Run:
   ```bash
   cd "d:\GitHub\UN1CA-A35x"
   git remote add origin https://github.com/<your-username>/UN1CA-A35x.git
   git push -u origin main
   ```
