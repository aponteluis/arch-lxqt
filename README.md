# arch-lxqt

A simple LXQt Desktop for my daily work C:

## Setup

| | |
|---|---|
| OS | Arch Linux |
| Desktop | LXQt on Openbox (X11), SDDM |
| Panel | lxqt-panel, bottom, 20 px |
| Terminal | QTerminal |
| Shell | bash |
| Launcher | rofi |
| File manager | PCManFM-Qt |
| Editor | Code - OSS |
| Font | JetBrainsMono Nerd Font |
| Icons | breeze-dark |
| Theme | MonoDark (LXQt, Openbox, QTerminal, rofi, GTK via gtk.css) |

## Structure

Every folder is a [GNU Stow](https://www.gnu.org/software/stow/) package laid out like `~`, so `stow <folder>` links its files into place.

| Folder | What's in it |
|---|---|
| `applications` | hides launcher entries I don't use |
| `autostart` | redshift and the monitor setup at login; the runner, power manager and some trays are off |
| `bash` | `.bashrc` and the prompt |
| `code` | Code - OSS settings, grays to match the theme |
| `fastfetch` | fastfetch config |
| `fontconfig` | grayscale font smoothing |
| `gtk` | GTK 3 and 4 settings, `gtk.css` with the grays |
| `librewolf` | sites get my time zone |
| `lxqt` | panel, shortcuts, session, notifications, monitor, power, MonoDark theme and palette |
| `mpv` | hardware decoding |
| `openbox` | `rc.xml` and the MonoDark title bars |
| `pcmanfm` | file manager and wallpaper |
| `pipewire` | JACK buffer for low latency (256 / 48000) |
| `qterminal` | terminal settings and the MonoDark color scheme |
| `rofi` | launcher |
| `xscreensaver` | blank and lock after 10 min |

The rest isn't stowed:

- `packages/`: `pkglist.txt` for the system, `music.txt` for the optional music stuff, `flatpaks.txt`
- `docs/music.md`: my music production setup
- `.stowrc`: stow links files, never whole folders

## Install

### 1. Arch with archinstall

| Option | Pick |
|---|---|
| Disk | only the system SSD, best-effort layout, ext4 |
| Bootloader | GRUB (this PC boots in BIOS mode) |
| Swap | zram |
| Kernel | linux-lts |
| Profile | Desktop → LXQt (brings Openbox and SDDM) |
| Graphics | Intel (open-source) |
| Audio | PipeWire |
| Network | NetworkManager |
| User | `apo`, superuser |
| Additional packages | `git stow base-devel nano htop` |

After the reboot SDDM shows up. Don't log in there, press `Ctrl+Alt+F2` and log in on the TTY.

### 2. Dotfiles

On the TTY, before the first LXQt login:

```
git clone https://github.com/aponteluis/arch-lxqt.git ~/.dotfiles
cd ~/.dotfiles
sudo pacman -S --needed - < packages/pkglist.txt
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
xargs flatpak install -y flathub < packages/flatpaks.txt
sudo systemctl enable sddm NetworkManager bluetooth cups.socket fstrim.timer
rm ~/.bashrc
stow applications autostart bash code fastfetch fontconfig gtk librewolf lxqt mpv openbox pcmanfm pipewire qterminal rofi xscreensaver
reboot
```

Then log in to LXQt on SDDM.

For music, follow [docs/music.md](docs/music.md).

## Notes

- xscreensaver replaces its link every time its settings window saves. After changing something there, run `cd ~/.dotfiles && stow --adopt xscreensaver`.
- `lxqt-clip.ini` is left out on purpose, it keeps the clipboard history.
- To update the package list: `pacman -Qqen | grep -vxFf packages/music.txt > packages/pkglist.txt`. New music plugins go in `music.txt` first.
- To add a config, move it and stow it on the same line, `mv <file> <folder>/... && stow <folder>`. LXQt writes a new empty file as soon as one goes missing, and then stow won't link over it.

## License

MIT, see [LICENSE](LICENSE).
