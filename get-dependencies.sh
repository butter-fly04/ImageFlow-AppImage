#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	base-devel         \
	desktop-file-utils \
	ffmpeg             \
	gettext            \
	git                \
	glib2              \
	gst-libav          \
	gst-plugins-bad    \
	gst-plugins-base   \
	gst-plugins-good   \
	gst-plugins-ugly   \
	gstreamer          \
	gtk4               \
	hicolor-icon-theme \
	libadwaita         \
	librsvg            \
	meson              \
	ninja              \
	pkgconf            \
	python             \
	python-gobject

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

echo "Building ImageFlow from source..."
echo "---------------------------------------------------------------"
git clone https://github.com/GS90/ImageFlow ./ImageFlow
(
	cd ./ImageFlow

	git fetch --tags origin
	TAG=$(git tag --sort=-v:refname | grep -viE 'rc|alpha|beta|pre' | head -1)
	git checkout "$TAG"
	echo "${TAG#v}" > ~/version

	meson setup build --prefix=/usr --libdir=lib --buildtype=release
	meson compile -C build
	meson install -C build
)
