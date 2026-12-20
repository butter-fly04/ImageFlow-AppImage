#!/usr/bin/env python3
"""Adapt ImageFlow's generated launcher to the AppImage layout.

Meson hardcodes the install prefix into the launcher: the data directory and
the locale directory both point at /usr/share, which does not exist inside a
mounted AppImage. Rewrite them to use SHARUN_DIR (set by sharun at runtime)
and normalize the shebang so the bundled python3 is used.
"""

import re
import sys

path = sys.argv[1]

with open(path) as f:
    src = f.read()

patched = re.sub(r"^#!.*$", "#!/usr/bin/env python3", src, count=1, flags=re.M)

replacements = (
    (
        "pkgdatadir = '/usr/share/imageflow'",
        "pkgdatadir = os.path.join("
        "os.environ.get('SHARUN_DIR', '/usr'), 'share', 'imageflow')",
    ),
    (
        "localedir = '/usr/share/locale'",
        "localedir = os.path.join("
        "os.environ.get('SHARUN_DIR', '/usr'), 'share', 'locale')",
    ),
)

for old, new in replacements:
    if old not in patched:
        sys.exit(f"pattern not found in {path}: {old}")
    patched = patched.replace(old, new)

with open(path, "w") as f:
    f.write(patched)
