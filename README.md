# VLC on Corner

When you leave VLC while a video is playing, it keeps going in an always-visible miniature in the
corner of the screen. It works when you switch windows, minimize or change workspaces. Built for
LXQt on X11.

![Demo: the video becomes a miniature when switching windows, is dragged, cancelled, brought back and returned to fullscreen](docs/demo.gif)

## Requirements

- An X11 session (it does not work on Wayland)
- VLC 3, with the default (Qt) interface and D-Bus control enabled, as shipped by Ubuntu
- Python 3 with PyGObject, dbus-python, GTK 3 and Wnck 3
- LXQt, for the keyboard shortcut and autostart
- Optional: a compositor, such as picom, for the fade effect

On Ubuntu, Lubuntu or Debian:

```
sudo apt install vlc python3-gi python3-dbus gir1.2-gtk-3.0 gir1.2-wnck-3.0 picom
```

Tested on Lubuntu 26.04 with LXQt, Openbox 3.6, VLC 3.0.23 and Python 3.14.

## Installation

```
./install.sh
```

## Usage

| Action | How |
|---|---|
| Cancel (pauses and minimizes VLC) | ✕ button or `Ctrl+Alt+V` |
| Create the miniature or bring it back | `Ctrl+Alt+V` again |
| Return to the original size | ⤢ button, double click, or VLC in the taskbar |
| Pause or resume | ⏸ button |
| Move | drag |

The buttons appear when you hover over the miniature. The shortcut can be changed in LXQt's
Shortcut Keys settings. Paused videos and music do not become a miniature.

## Customization

Size: add `--width 640` to the `Exec` line of `~/.config/autostart/vlc-on-corner.desktop`.
The minimum is 485, a limit set by VLC itself. Reinstalling undoes this change.

Transition: the timings are in `FADE_OUT`, `FADE_IN` and `SLIDE`, at the top of `vlc-on-corner`;
edit them and reinstall. The fade needs a compositor (picom); without one, the miniature only
slides.

```
pkill -f bin/vlc-on-corner                      # turn off until the next login
rm ~/.config/autostart/vlc-on-corner.desktop    # stop starting at login
```

## Limitations

- "Show desktop" (Meta+D) also hides the miniature.
- If a video ends while in the miniature, the next one opened in the same window starts in
  fullscreen.

## Roadmap and contributing

The project is currently tested only on LXQt with Openbox, on X11. Contributions are welcome,
especially on these points:

- **Other X11 environments (XFCE, MATE, Cinnamon):** the miniature uses standard window features
  and should work, but this has not been tested. What is tied to LXQt is the installation:
  - `register-shortcut` uses LXQt's shortcut service. Elsewhere, the shortcut has to be created in
    the system settings, with the command `vlc-on-corner toggle`.
  - `install.sh` stops with an error when that service is missing; it should warn and continue.
  - The autostart entry is generated with `OnlyShowIn=LXQt`.
- **Wayland:** a regular program cannot see the active window or move another program's window. It
  needs one implementation per environment, such as a GNOME Shell extension or a KWin script.
- **Intermittent failure:** with VLC maximized, the miniature once failed to appear during testing.
  The cause is unknown; ways to reproduce it are very helpful.
- **Known limitations:** the items in the section above.

To contribute, open an issue or a pull request. When reporting a problem, include your
distribution, desktop environment, window manager, VLC version, and whether VLC was in fullscreen,
maximized or in a regular window.

## License

[MIT](LICENSE)
