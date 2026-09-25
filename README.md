# twingate-tray

A tiny top-bar indicator for the [Twingate](https://www.twingate.com/) Linux client.
Shows whether Twingate is online and gives you a one-click Connect / Disconnect.

Built for [COSMIC](https://system76.com/cosmic) on Arch, but it only needs a
desktop that renders AppIndicator / StatusNotifier tray icons, so it should work
on GNOME (with the AppIndicator extension), KDE Plasma, Cinnamon, XFCE, and friends.

## What it does

- Polls `twingate status` and `systemctl is-active twingate` every 5 seconds.
- White icon when online, grey when anything else.
- Menu: current status, **Connect** / **Disconnect**, **Hide tray icon**.
- On Connect it also starts Twingate's own `twingate-desktop-notifier` user
  service so sign-in prompts show up as desktop notifications.

That's it. ~90 lines of Python, no daemon of its own, no config.

## Requirements

- The official Twingate Linux client (`twingate`, `twingated`, `twingate-notifier`)
- Python 3 with GObject introspection
- GTK 3 and AppIndicator3 typelibs

Arch:

```sh
sudo pacman -S python-gobject gtk3 libappindicator-gtk3
```

Debian / Ubuntu:

```sh
sudo apt install python3-gi gir1.2-gtk-3.0 gir1.2-ayatanaappindicator3-0.1
```

Fedora:

```sh
sudo dnf install python3-gobject gtk3 libappindicator-gtk3
```

## Install

```sh
git clone https://github.com/cpierce/twingate-cosmic-tray-app.git
cd twingate-cosmic-tray-app
./install.sh
```

This copies the script to `~/.local/bin/twingate-tray`, the icons to
`~/.local/share/twingate-tray/icons/`, and an autostart entry to
`~/.config/autostart/`. Nothing touches system directories.

Start it right away with `twingate-tray &`, or just log out and back in.

To run straight from the checkout without installing: `./twingate-tray`.

Remove everything with `./uninstall.sh`.

## Passwordless toggling (optional)

Connect / Disconnect run `systemctl start|stop twingate`. By default polkit
asks an admin (`wheel`) user for their password each time. To skip the prompt
for just this one unit:

```sh
sudo install -m 644 polkit/50-twingate-tray.rules /etc/polkit-1/rules.d/
```

Adjust the group name in the rule if your distro uses `sudo` instead of `wheel`.

## Why not the official client's tray?

The Linux client is headless. Sign-in flows work through
`twingate-notifier`, but there's no indicator and no quick toggle. This fills
that gap without pulling in anything heavier than GTK.

## License

MIT. See [LICENSE](LICENSE).

The tray icons are a monochrome rendering of the Twingate logomark, which is
a trademark of Twingate, Inc. This project is not affiliated with or endorsed
by Twingate.
