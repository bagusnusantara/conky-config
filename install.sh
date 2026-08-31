#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config/conky"
AUTOSTART_DIR="$HOME/.config/autostart"

echo "=== Memulai Instalasi Conky Config ==="

# 1. Pastikan folder tujuan ada
mkdir -p "$CONFIG_DIR"
mkdir -p "$AUTOSTART_DIR"

# 2. Salin file config, script, quotes
echo "-> Menyalin konfigurasi ke $CONFIG_DIR..."
cp "$SCRIPT_DIR/conky.conf" "$CONFIG_DIR/"
cp "$SCRIPT_DIR/greet.sh" "$CONFIG_DIR/"
cp "$SCRIPT_DIR/quotes.txt" "$CONFIG_DIR/"
chmod +x "$CONFIG_DIR/greet.sh"

# 3. Salin autostart
echo "-> Mengaktifkan autostart..."
cp "$SCRIPT_DIR/conky.desktop" "$AUTOSTART_DIR/"

# 4. Deteksi Network Interface WiFi laptop secara otomatis
WIFI_IF=$(ip -o link show 2>/dev/null | awk -F': ' '{print $2}' | grep -E '^wl' | head -n 1)
if [ -n "$WIFI_IF" ] && [ "$WIFI_IF" != "wlo1" ]; then
    echo "-> Menyesuaikan interface WiFi yang terdeteksi ($WIFI_IF)..."
    sed -i "s/wlo1/$WIFI_IF/g" "$CONFIG_DIR/conky.conf"
fi

# 5. Cek Font Source Code Pro
if command -v fc-list >/dev/null 2>&1; then
    if ! fc-list : family | grep -iq "Source Code Pro"; then
        echo "-> Peringatan: Font 'Source Code Pro' belum terdeteksi. Silakan pasang paket font (misal: source-code-pro-fonts / adobe-source-code-pro-fonts)."
    fi
fi

echo "=== Instalasi Selesai! ==="
echo "Untuk menjalankan conky sekarang : conky -c ~/.config/conky/conky.conf -d"
echo "Untuk menghentikan conky          : killall conky"
