
#!/usr/bin/env bash

set -e

echo "Starting install..."

# Update system
sudo pacman -Syu --noconfirm

# Install official packages
sudo pacman -S --noconfirm fastfetch hyprland steam discord easyeffects nm-connection-editor sddm prismlauncher xdg-desktop-portal xdg-desktop-portal-hyprland openbsd-netcat git curl

sudo systemctl enable sddm.service

# Install AUR packages
paru -S --noconfirm  caelestia-shell  fthr-clips-bin

cd
cd ~/.config/hypr 
rm hyprland.lua
mv ~/cachyos-fresh-install-public/hyprland.lua .

mkdir -p ~/.config/caelestia
cd ~/.config/caelestia
rm shell.json
mv ~/cachyos-fresh-install-public/shell.json .

echo "Installation completed!"

