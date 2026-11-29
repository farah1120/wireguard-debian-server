#!/bin/bash
# Skrip Otomasi Setup WireGuard VPN di Debian 12
# Dibuat oleh Farah Amimah untuk Portofolio GitHub

CONFIG_DIR="/etc/wireguard"
SERVER_IP="192.168.15.1" # IP Host-Only Debian Anda
WG_PORT="51820"
WG_NET="10.8.0.0/24"

echo "[+] Membuat direktori konfigurasi WireGuard..."
sudo mkdir -p $CONFIG_DIR
cd $CONFIG_DIR

if [ ! -f "server_private.key" ]; then
    wg genkey | sudo tee server_private.key | wg pubkey | sudo tee server_public.key
fi

PRIV_KEY=$(sudo cat server_private.key)
PUB_KEY=$(sudo cat server_public.key)

echo "[+] Menulis konfigurasi wg0.conf..."
sudo bash -c "cat > $CONFIG_DIR/wg0.conf <<EOF
[Interface]
PrivateKey = $PRIV_KEY
Address = 10.8.0.1/24
ListenPort = $WG_PORT
SaveConfig = true
PostUp = iptables -A FORWARD -i wg0 -j ACCEPT; iptables -t nat -A POSTROUTING -o ens33 -j MASQUERADE
PostDown = iptables -D FORWARD -i wg0 -j ACCEPT; iptables -t nat -D POSTROUTING -o ens33 -j MASQUERADE
EOF"

echo "[+] Mengaktifkan layanan WireGuard..."
sudo systemctl enable --now wg-quick@wg0
echo "[✔] Setup Server WireGuard Selesai!"
