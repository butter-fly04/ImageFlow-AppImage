<div align="center">

# ImageFlow-AppImage 🎞️

[![GitHub Downloads](https://img.shields.io/github/downloads/butter-fly04/ImageFlow-AppImage/total?logo=github&label=GitHub%20Downloads)](https://github.com/butter-fly04/ImageFlow-AppImage/releases/latest)
[![CI Build Status](https://github.com/butter-fly04/ImageFlow-AppImage/actions/workflows/appimage.yml/badge.svg)](https://github.com/butter-fly04/ImageFlow-AppImage/releases/latest)
[![Latest Stable Release](https://img.shields.io/github/v/release/butter-fly04/ImageFlow-AppImage)](https://github.com/butter-fly04/ImageFlow-AppImage/releases/latest)

<p align="center">
  <img src="https://raw.githubusercontent.com/GS90/ImageFlow/main/data/icons/hicolor/scalable/apps/tech.digiroad.ImageFlow.svg" width="128" />
</p>

| Latest Stable Release | Upstream URL |
| :---: | :---: |
| [Click here](https://github.com/butter-fly04/ImageFlow-AppImage/releases/latest) | [Click here](https://github.com/GS90/ImageFlow) |

</div>

---

Application for converting video files to high-quality animated **GIF**, **WebP** and **AVIF** images using FFmpeg. Output size, frame rate, filters (interpolation, dithering), palette generation, color count and the time range can all be configured, and the result can be previewed before saving.

Unlike the lightweight AppImage published upstream, this build bundles everything it needs: Python with PyGObject, GTK4 and libadwaita, GStreamer with its codecs for video preview, and the `ffmpeg`/`ffprobe` tools for the conversion itself. No host packages (not even ffmpeg) are required.

AppImage made using [quick-sharun](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/useful-tools/quick-sharun.sh), which makes it extremely easy to turn any binary into a portable package reliably without using containers or similar tricks. 

**This AppImage bundles everything and it should work on any Linux distro, including old and musl-based ones.**

This AppImage doesn't require FUSE to run at all, thanks to the [uruntime](https://github.com/VHSgunzo/uruntime).

This AppImage is also supplied with a self-updater by default, so any updates to this application won't be missed, you will be prompted for permission to check for updates and if agreed you will then be notified when a new update is available.

Self-updater is disabled by default if AppImage managers like [am](https://github.com/ivan-hc/AM), [soar](https://github.com/pkgforge/soar) or [dbin](https://github.com/xplshn/dbin) exist, which manage AppImage updates.

---

More at: [AnyLinux-AppImages](https://pkgforge-dev.github.io/Anylinux-AppImages/)
