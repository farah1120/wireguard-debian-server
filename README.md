# Debian 12 WireGuard VPN Server & MikroTik Integration

Proyek infrastruktur jaringan mandiri yang mengonfigurasi Server VPN berbasis **WireGuard** di atas sistem operasi **Debian 12 (Bookworm)**, terintegrasi dengan topologi router MikroTik (Hotspot & Bridging) dan antarmuka virtual VMware.

## 📐 Topologi Jaringan
- **Internet Source:** IndiHome via Wireless MikroTik (`capung76` - `192.168.1.0/24`)
- **Local Hotspot:** MikroTik Virtual AP (`fvntra` - `192.168.20.0/29`)
- **Server Debian 12 (VMware):**
  - `ens33` (DHCP Client dari Hotspot MikroTik: `192.168.20.x`)
  - `ens37` (Host-Only Local Network: `192.168.15.1/28`)
- **VPN Subnet:** `10.8.0.0/24`

## 🚀 Cara Instalasi
1. Clone repository ini ke server Debian 12 Anda:
   \`\`\`bash
   git clone https://github.com/farah1120/wireguard-debian-server.git
   cd wireguard-debian-server
   \`\`\`
2. Jalankan skrip instalasi otomatis:
   \`\`\`bash
   sudo ./setup-wg.sh
   \`\`\`
