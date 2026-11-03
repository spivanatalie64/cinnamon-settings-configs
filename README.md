# cinnamon-settings-configs

Cinnamon settings for this machine.

Right now there is one thing in here: the **Layout Modes** page, which lets the
desktop be arranged in one of four ways.

## Layout Modes

Open it from the system settings, or straight from the terminal:

```
cinnamon-settings layout
```

| Mode | What it does |
| --- | --- |
| **macOS** | A menu bar along the top of the screen, a separate dock along the bottom holding the window list, and the window buttons on the left of every titlebar. |
| **Windows** | A taskbar along the bottom: the menu applet as the start button on the left, the window list centred, the system tray and clock on the right. |
| **Window Manager** | A slim bar along the bottom that stays out of the way, the window list centred, and tiling turned on so the desktop is driven from the keyboard. |
| **AcreetionOS** | One bar along the bottom, the "Acreetion OS" menu on the left followed by the window list, the system tray and clock on the right, the bar hides intelligently. |

Picking a mode rearranges the desktop there and then. Cinnamon watches the
settings keys while it runs, so there is no logout and no shell restart.

Nothing is lost when the mode changes. The systray, the clock and any applet
added by hand stay where they are - only the menu, the separator and the
window list are moved - and the applets of a panel a mode drops are moved onto
the main panel rather than deleted.

The same modes are available from the command line, which is handy for setting
a machine up:

```
acreetionos-layout-mode --list      # the modes and their names
acreetionos-layout-mode --current   # the mode that is in use
acreetionos-layout-mode --describe macos
acreetionos-layout-mode macos       # apply one
```

The mode that is in use is written to `~/.config/acreetionos/layout-mode`.

## Installing

```
git clone https://gitlab.acreetionos.org/natalie/cinnamon-settings-configs.git
cd cinnamon-settings-configs
sudo ./install.sh
```

`uninstall.sh` takes it out again.

The repository holds the files under the paths they are installed at, so what
is in `usr/` is what ends up in `/usr`.

| File | Installed as |
| --- | --- |
| `usr/lib/acreetionos/layout_modes.py` | the modes themselves and the code that applies one |
| `usr/bin/acreetionos-layout-mode` | the command line tool |
| `usr/share/cinnamon/cinnamon-settings/modules/cs_layout.py` | the settings page |
| `usr/share/icons/hicolor/scalable/categories/cs-layout.svg` | the icon for the page |
| `usr/share/applications/cinnamon-settings-layout.desktop` | so the page can be opened on its own |

## How it works

Cinnamon keeps the whole desktop arrangement in a handful of gsettings keys:

* `org.cinnamon panels-enabled` - the panels, as `panel-id:monitor:position`
* `org.cinnamon panels-height`, `panels-autohide`, `panels-show-delay`, `panels-hide-delay`
* `org.cinnamon enabled-applets` - the applets, as `panel:zone:order:uuid:applet-id`
* `org.cinnamon.desktop.wm.preferences button-layout` - where the window buttons go
* `org.cinnamon.muffin edge-tiling`, `tile-maximize` - the tiling behaviour

A layout mode is a named snapshot of those keys, which is why applying one is
a handful of writes rather than anything clever.

Two details are worth knowing about:

* **The macOS mode needs a second panel** for the dock. Cinnamon only creates
  a panel that has an applet in it, so the dock is given the window list
  before the panel is created. It uses the panel id `90` so it cannot collide
  with a panel added by hand - Cinnamon hands out the lowest free id.
* **The mode in use is kept in a file** rather than in a gsettings key, because
  a new schema would have to be compiled into `gschemas.compiled` and nothing
  here runs `glib-compile-schemas`. When there is no file the page works out
  the mode from the desktop itself, so a fresh session shows the layout it is
  actually in.
