#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(cat ~/version)
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/tech.digiroad.ImageFlow.svg
export DESKTOP=/usr/share/applications/tech.digiroad.ImageFlow.desktop
export DEPLOY_GTK=1
export GTK_DIR=gtk-4.0
export DEPLOY_PYTHON=1
export DEPLOY_GSTREAMER=1
export DEPLOY_LOCALE=1
export STARTUPWMCLASS=tech.digiroad.ImageFlow # Default to Wayland's wmclass. For X11, GTK_CLASS_FIX will force the wmclass to be the Wayland one.
export GTK_CLASS_FIX=1

# Point the generated Python launcher at the AppImage mount instead of /usr
python3 ./patches/fix-launcher.py /usr/bin/imageflow

# Deploy dependencies. ImageFlow is a Python/GTK4 app, so its GTK, libadwaita
# and PyGObject dependencies are loaded through GObject-Introspection rather
# than ldd; add them explicitly so quick-sharun bundles their closures.
quick-sharun /usr/bin/imageflow \
             /usr/bin/ffmpeg \
             /usr/bin/ffprobe \
             /usr/lib/libgtk-4.so* \
             /usr/lib/libadwaita-1.so* \
             /usr/lib/libgdk_pixbuf-2.0.so* \
             /usr/lib/libgirepository-*.so*

# Include appstream metadata so the About dialog can read it
mkdir -p ./AppDir/share/metainfo
cp /usr/share/metainfo/tech.digiroad.ImageFlow.metainfo.xml ./AppDir/share/metainfo/

# quick-sharun strips DBusActivatable from the desktop file; drop the matching
# D-Bus service file too, since its Exec path is not valid inside the AppImage.
rm -f ./AppDir/share/dbus-1/services/tech.digiroad.ImageFlow.service

# Sanity checks
test -x ./AppDir/bin/imageflow
grep -q SHARUN_DIR ./AppDir/bin/imageflow
test -x ./AppDir/bin/python3
test -x ./AppDir/bin/ffmpeg
test -x ./AppDir/bin/ffprobe
ls ./AppDir/lib/libgtk-4.so* >/dev/null
ls ./AppDir/lib/libadwaita-1.so* >/dev/null
ls ./AppDir/lib/python3.* >/dev/null
test -f ./AppDir/lib/girepository-1.0/Gtk-4.0.typelib
test -f ./AppDir/lib/girepository-1.0/Adw-1.typelib
test -d ./AppDir/lib/gstreamer-1.0
test -f ./AppDir/share/imageflow/imageflow.gresource
test -f ./AppDir/share/metainfo/tech.digiroad.ImageFlow.metainfo.xml

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the final app
quick-sharun --test ./dist/*.AppImage
