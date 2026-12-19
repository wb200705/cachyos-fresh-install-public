
#!/usr/bin/env bash

set -e

echo "Starting install..."

# Update system
sudo pacman -Syu --noconfirm

# Install official packages
sudo pacman -S --noconfirm fastfetch librewolf hyprland steam discord easyeffects nm-connection-editor sddm prismlauncher xdg-desktop-portal xdg-desktop-portal-hyprland openbsd-netcat git curl paru

sudo systemctl enable sddm.service

# Install AUR packages
paru -S --noconfirm  caelestia-shell  fthr-clips-bin

cd
mkdir -p ~/.config/hypr 
cd ~/.config/hypr 
mv ~/cachyos-fresh-install-public/hyprland.lua .

mkdir -p ~/.config/caelestia
cd ~/.config/caelestia
mv ~/cachyos-fresh-install-public/shell.json .

paru -S -noconfirm aur/quickshell-git
sudo pacman -Rdd -noconfirm noctalia-qs

echo "Installation completed!"

reboot

