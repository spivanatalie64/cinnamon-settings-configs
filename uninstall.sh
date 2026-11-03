#!/bin/sh
# Remove the Layout Modes settings page again.
#
# Run it as root:
#     sudo ./uninstall.sh

set -eu

prefix="${DESTDIR:-}"

rm -f "$prefix/usr/bin/acreetionos-layout-mode"
rm -f "$prefix/usr/lib/acreetionos/layout_modes.py"
rm -f "$prefix/usr/share/cinnamon/cinnamon-settings/modules/cs_layout.py"
rm -f "$prefix/usr/share/icons/hicolor/scalable/categories/cs-layout.svg"
rm -f "$prefix/usr/share/applications/cinnamon-settings-layout.desktop"

# The library directory is ours and nothing else lives in it.
rmdir "$prefix/usr/lib/acreetionos" 2>/dev/null || true

if [ -z "$prefix" ]; then
    if command -v gtk-update-icon-cache >/dev/null 2>&1; then
        gtk-update-icon-cache -f -t /usr/share/icons/hicolor || true
    fi
    if command -v update-desktop-database >/dev/null 2>&1; then
        update-desktop-database -q /usr/share/applications || true
    fi
fi

echo "Removed the Layout Modes settings page."
