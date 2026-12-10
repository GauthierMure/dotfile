## Dotfiles — Arch Linux & MangoWC

Configuration personnelle pour **Arch Linux** (et dérivées comme CachyOS) sous le compositeur Wayland **MangoWC**, calibrée pour un **Framework 13 (AMD Ryzen AI 300)** avec le thème *Forrest* (`#14192a` / `#4eb8cc` / `#5eead4` / `#f7a899`).

## Pile logicielle

| Composant | Logiciel |
| :--- | :--- |
| **Compositeur Wayland** | MangoWC |
| **Barre de statut** | Waybar (profils d'alimentation, mises à jour auto-masquées, réseau) |
| **Terminal** | Ghostty |
| **Lanceur & Powermenu** | Rofi |
| **Notifications & OSD** | Mako (OSD centré en bas avec icônes dynamiques volume/luminosité) |
| **Réseau Wi-Fi** | NetworkManager + `iwd` + `impala` |
| **Monitoring & Infos** | `btop` (thème *Forrest*) |
| **Navigateur** | Zen Browser |
| **Énergie & Ventilation** | `power-profiles-daemon`, `swayidle`, `fw-fanctrl` |

## Installation rapide

Sur une nouvelle installation d'Arch Linux (avec `git` installé) :

```bash
git clone [https://github.com/GauthierMure/dotfile.git](https://github.com/GauthierMure/dotfile.git) ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh dotfile
