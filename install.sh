#!/bin/sh
# Install the Layout Modes settings page into the system.
#
# The files in this repository are laid out under usr/ the same way they are
# installed, so this is a list of copies and nothing else.
#
# Run it as root:
#     sudo ./install.sh
#
# Set DESTDIR to install somewhere else, which is what the packaging does.

set -eu

prefix="${DESTDIR:-}"
here="$(cd -- "$(dirname -- "$0")" && pwd)"

install -Dm755 "$here/usr/bin/acreetionos-layout-mode" \
    "$prefix/usr/bin/acreetionos-layout-mode"
install -Dm644 "$here/usr/lib/acreetionos/layout_modes.py" \
    "$prefix/usr/lib/acreetionos/layout_modes.py"
install -Dm644 "$here/usr/share/cinnamon/cinnamon-settings/modules/cs_layout.py" \
    "$prefix/usr/share/cinnamon/cinnamon-settings/modules/cs_layout.py"
install -Dm644 "$here/usr/share/icons/hicolor/scalable/categories/cs-layout.svg" \
    "$prefix/usr/share/icons/hicolor/scalable/categories/cs-layout.svg"
install -Dm644 "$here/usr/share/applications/cinnamon-settings-layout.desktop" \
    "$prefix/usr/share/applications/cinnamon-settings-layout.desktop"

# The caches are only worth rebuilding when installing into the real system.
if [ -z "$prefix" ]; then
    if command -v gtk-update-icon-cache >/dev/null 2>&1; then
        gtk-update-icon-cache -f -t /usr/share/icons/hicolor || true
    fi
    if command -v update-desktop-database >/dev/null 2>&1; then
        update-desktop-database -q /usr/share/applications || true
    fi
fi

echo "Installed the Layout Modes settings page."
echo "Open it with: cinnamon-settings layout"
