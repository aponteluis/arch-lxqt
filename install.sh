#!/usr/bin/env bash
# Installs the packages and links the configs.
# Run it on the TTY before the first desktop login. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")"

if [[ $EUID -eq 0 ]]; then
    echo "Run it as your user, not as root." >&2
    exit 1
fi

echo ":: Packages"
# 32-bit repo, some games need it
grep -q '^\[multilib\]' /etc/pacman.conf ||
    sudo sed -i '/^#\[multilib\]/,/^#Include/ s/^#//' /etc/pacman.conf
sudo pacman -Syu --needed - < packages/pkglist.txt
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
xargs -r flatpak install -y --or-update flathub < packages/flatpaks.txt

echo ":: Services"
sudo systemctl enable sddm NetworkManager bluetooth cups.socket systemd-timesyncd fstrim.timer
systemctl --user enable ssh-agent.socket

echo ":: Configs"
# remove the stock .bashrc, leave an edited one alone
cmp -s ~/.bashrc /etc/skel/.bashrc && rm ~/.bashrc
# every folder is a stow package except these two
stow -t ~ $(ls -d */ | grep -vx -e packages/ -e docs/)

echo ":: Done. Reboot, then log in."
