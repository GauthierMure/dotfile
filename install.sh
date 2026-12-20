#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Paquets des dépôts officiels Arch
OFFICIAL_PKGS=(
    git base-devel fish neovim
    umbriel waybar mako ghostty rofi btop fastfetch matugen
    networkmanager iwd
    power-profiles-daemon swayidle
    brightnessctl wireplumber libnotify
    pacman-contrib ttf-jetbrains-mono-nerd
)

# Paquets AUR / dépôts tiers (retire mangowm-git si tu n'utilises plus que Umbriel)
AUR_PKGS=(
    impala
    zen-browser-bin
    fw-fanctrl-git
    luciole
    awww
)

echo "==> 1. Mise à jour du système et installation des paquets officiels..."
sudo pacman -Syu --needed --noconfirm "${OFFICIAL_PKGS[@]}"

echo "==> 2. Installation de paru (si absent)..."
if ! command -v paru &>/dev/null; then
    tmp_dir=$(mktemp -d)
    git clone https://aur.archlinux.org/paru-bin.git "$tmp_dir/paru-bin"
    (cd "$tmp_dir/paru-bin" && makepkg -si --noconfirm)
    rm -rf "$tmp_dir"
fi

echo "==> 3. Installation des paquets AUR, awww et luciole..."
paru -S --needed --noconfirm "${AUR_PKGS[@]}"

echo "==> 4. Configuration de NetworkManager avec le backend iwd..."
sudo mkdir -p /etc/NetworkManager/conf.d
printf "[device]\nwifi.backend=iwd\n" | sudo tee /etc/NetworkManager/conf.d/wifi_backend.conf >/dev/null

echo "==> 5. Activation des services système..."
sudo systemctl disable --now wpa_supplicant.service 2>/dev/null || true
sudo systemctl enable --now iwd.service
sudo systemctl enable --now NetworkManager.service
sudo systemctl enable --now power-profiles-daemon.service
sudo systemctl enable --now fw-fanctrl.service 2>/dev/null || true

echo "==> 6. Déploiement des fichiers de configuration (.config)..."
mkdir -p "$HOME/.config"
for dir in "$DOTFILES_DIR/.config/"*; do
    name="$(basename "$dir")"
    target="$HOME/.config/$name"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "${target}.bak.$(date +%s)"
    fi
    ln -sfn "$dir" "$target"
done

echo "==> 7. Déploiement des fonds d'écran (~/Images/Wallpapers)..."
if [ -d "$DOTFILES_DIR/wallpapers" ]; then
    mkdir -p "$HOME/Images"
    target_wp="$HOME/Images/Wallpapers"
    if [ -e "$target_wp" ] && [ ! -L "$target_wp" ]; then
        mv "$target_wp" "${target_wp}.bak.$(date +%s)"
    fi
    ln -sfn "$DOTFILES_DIR/wallpapers" "$target_wp"
fi

echo "==> 8. Adaptation des chemins absolus et droits d'exécution..."
sed -i "s|/home/gauthier|$HOME|g" "$DOTFILES_DIR/.config/waybar/config.jsonc" 2>/dev/null || true
sed -i "s|/home/gauthier|$HOME|g" "$DOTFILES_DIR/.config/btop/btop.conf" 2>/dev/null || true
sed -i "s|/home/gauthier|$HOME|g" "$DOTFILES_DIR/.config/mango/config.conf" 2>/dev/null || true
sed -i "s|/home/gauthier|$HOME|g" "$DOTFILES_DIR/.config/umbriel/config.toml" 2>/dev/null || true
chmod +x "$DOTFILES_DIR/.config/mango/"*.sh 2>/dev/null || true
chmod +x "$DOTFILES_DIR/.config/waybar/"*.sh 2>/dev/null || true
chmod +x "$DOTFILES_DIR/.config/umbriel/"*.sh 2>/dev/null || true

echo "==> 9. Génération initiale du thème matugen et validation Umbriel..."
mkdir -p "$HOME/.config/ghostty/themes" "$HOME/.config/btop/themes" "$HOME/.config/nvim/colors"
first_wp=$(find -L "$HOME/Images/Wallpapers" -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | sort | head -n 1 || true)
if [ -n "$first_wp" ]; then
    matugen image "$first_wp" --source-color-index 0 || true
fi
umbriel config validate || true

echo "==> Déploiement terminé ! Redémarre ou lance Umbriel (ou MangoWC)."
