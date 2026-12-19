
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

hyprland

wget -O hyprland.lua "https://raw.githubusercontent.com/wb200705/Cachyos-fresh-install/refs/heads/main/.config/hypr/hyprland.lua?token=GHSAT0AAAAAAES3SQQ75SFQFVLU57MRD7RU2ZFCN7A"
cd ~/.config/hypr
rm hyprland.lua
mv ~/hyprland.lua .

wget -O shell.json https://raw.githubusercontent.com/wb200705/Cachyos-fresh-install/refs/heads/main/.config/caelestia/shell.json?token=GHSAT0AAAAAAES3SQQ7Q6HBXND2YD7CK54C2ZFC5GQ 
mkdir -p ~/.config/caelestia
cd ~/.config/caelestia
rm shell.json
mv ~/shell.json .

echo "Installation completed!"

