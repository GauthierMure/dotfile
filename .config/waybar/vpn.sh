#!/usr/bin/env bash
set -euo pipefail

vpn_name=""

# 1. Connexions VPN / WireGuard gérées par NetworkManager
if command -v nmcli &>/dev/null; then
    vpn_name=$(nmcli -t -f NAME,TYPE connection show --active 2>/dev/null \
        | awk -F: '$2 == "vpn" || $2 == "wireguard" {print $1; exit}' || true)
fi

# 2. Fallback : interfaces réseau actives (wg-quick, OpenVPN, Proton, Mullvad, Tailscale...)
if [ -z "$vpn_name" ]; then
    vpn_name=$(ip -o link show up 2>/dev/null \
        | awk -F': ' '{print $2}' \
        | cut -d'@' -f1 \
        | grep -E '^(tun|tap|wg|proton|mullvad|nordlynx|tailscale|cloudflare|warp)' \
        | head -n 1 || true)
fi

if [ -n "$vpn_name" ]; then
    safe_name=${vpn_name//\"/\\\"}
    printf '{"text":" %s","tooltip":"VPN actif : %s","class":"connected"}\n' "$safe_name" "$safe_name"
else
    printf '{"text":""}\n'
fi
