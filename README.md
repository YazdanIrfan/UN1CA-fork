<h1 align="center">
  <img loading="lazy" src="readme-res/banner.png"/>
</h1>
<p align="center">
  <a href="https://github.com/YazdanIrfan/UN1CA-fork/blob/main/LICENSE"><img loading="lazy" src="https://img.shields.io/github/license/YazdanIrfan/UN1CA-fork?style=for-the-badge&logo=github"/></a>
  <a href="https://github.com/YazdanIrfan/UN1CA-fork/commits/main"><img loading="lazy" src="https://img.shields.io/github/last-commit/YazdanIrfan/UN1CA-fork/main?style=for-the-badge"/></a>
  <a href="https://github.com/YazdanIrfan/UN1CA-fork/stargazers"><img loading="lazy" src="https://img.shields.io/github/stars/YazdanIrfan/UN1CA-fork?style=for-the-badge"/></a>
  <a href="https://github.com/YazdanIrfan/UN1CA-fork/actions/workflows/ci.yml"><img loading="lazy" src="https://img.shields.io/github/actions/workflow/status/YazdanIrfan/UN1CA-fork/ci.yml?style=for-the-badge"/></a>
</p>
<p align="center">UN1CA-fork is a customized and refined custom firmware for Samsung Galaxy devices based on UN1CA.</p>

<p align="center">
  <a href="https://github.com/YazdanIrfan/UN1CA-fork/discussions">🚀 Discussions</a>
  •
  <a href="https://github.com/YazdanIrfan/UN1CA-fork">📦 Repository</a>
</p>

# What is UN1CA-fork?
UN1CA-fork is a custom firmware for Samsung Galaxy devices, designed to provide a refined, optimized and feature-rich One UI experience.
It integrates numerous improvements, optimizations, custom branding, and system-level enhancements.

The UN1CA build system automatically builds the required tools, downloads and extracts firmware components, applies the required patches and generates a flashable zip for the target device.

The goal is to deliver a fast, smooth and modern UX while offering additional tools, modifications and system‑level enhancements tailored for power users.

# Features
### Core features:
- Based on Samsung Galaxy A34 5G (`a34x`) Native Base (MSSI) with Galaxy S24 FE (`b7sxxx`) flagship feature ports
- EROFS powered
- Galaxy S25 wallpapers, notification sounds and brand sounds included
- Galaxy AI suite ported:
  - Generative photo edit & photo assist (PhotoEditor AI Full)
  - Drawing assist (SketchBook)
  - Interpreter (Bixby Interpreter)
  - Generative AI wallpapers (AiWallpaper & AICore)
  - Audio, object, shadow and reflection erasers
  - Image clipper & smart lasso
  - Live effects & 3D photo (LiveEffectService)
  - Semantic search & AI revital
- High end One UI animations
- Native/live blur support
- AOD clock transition support
- Adaptive refresh rate support (seamless 60Hz/120Hz dynamic switching)
- Extra brightness support
- Edge lighting support
- Battery health & regulatory info support
- Multi user support
- Camera privacy toggle support
- Debloated from useless system services and telemetry bloatware
- Dual Messenger available for all apps
- Custom FlipFont fonts support (install any third-party font)
- Outdoor mode support
- Auto PIN confirm with 4 digits (without pressing OK)
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) integrated
- [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) integrated
- Extra CSC features enabled (Call recording, Hiya caller ID, Network speed in status bar)

> **Note on DeX**: Samsung DeX is not supported on Galaxy A34 5G due to hardware lack of DisplayPort over USB-C.

### UN1CA-exclusive features:
- Integrated OTA updates app
- Native/live blur toggle
- One UI Home animations option
- Vulkan renderer toggle
- Key attestation spoof ([TrickyStore](https://github.com/5ec1cff/TrickyStore)) options*
- Play Integrity Fix integrated
- Ability to hide installed apps ([Hide My Applist](https://github.com/Dr-TSNG/Hide-My-Applist))
- Ability to hide developer options
- Allow app downgrade toggle
- Allow installing apps with old targetSdk toggle
- Allow secure screenshot toggle
- Screenshot/screen recording detection toggle
- Unlimited backup storage on Google Photos
- Games FPS unlock toggle

\* Requires a valid keybox

# Licensing
This project is licensed under the terms of the [GNU General Public License v3.0](LICENSE). External dependencies might be distributed under a different license, such as:
- [android-tools](https://github.com/nmeum/android-tools), licensed under the [Apache License 2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE)
- [apktool](https://github.com/iBotPeaches/Apktool), licensed under the [Apache License 2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md)
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/), dual license ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0), [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat), licensed under the [MIT License](https://github.com/xpirt/img2sdat/blob/master/LICENSE)
- [platform_build](https://android.googlesource.com/platform/build/) (ext4_utils, f2fs_utils, signapk), licensed under the [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)

# Contributors
<a href="https://github.com/salvogiangri/UN1CA/graphs/contributors"><img loading="lazy" src="https://contrib.rocks/image?repo=salvogiangri/UN1CA"/></a>

# Credits
A special thanks goes to the following for their invaluable contributions in no particular order:
- **[ShaDisNX255](https://github.com/ShaDisNX255)** for his help, time and for his [NcX ROM](https://github.com/ShaDisNX255/NcX_Stock) which inspired this project
- **[DavidArsene](https://github.com/DavidArsene)** for his help and time
- **[paulowesll](https://github.com/paulowesll)** for his help and support
- **[Simon1511](https://github.com/Simon1511)** for his support and some of the device-specific patches
- **[ananjaser1211](https://github.com/ananjaser1211)** for troubleshooting and his time
- **[Fede2782](https://github.com/Fede2782)** for his contributions and help with Exynos/MTK support
- **[iDrinkCoffee](https://github.com/iDrinkCoffee-TG)** and **[RisenID](https://github.com/RisenID)** for their support
- **[LineageOS Team](https://www.lineageos.org/)** for their original [OTA updater implementation](https://github.com/LineageOS/android_packages_apps_Updater)
- *All the UN1CA project forks, contributors, testers and users ❤️*
