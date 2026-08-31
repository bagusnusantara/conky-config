# Conky Configuration — Catppuccin Mocha

Konfigurasi Conky minimalis bergaya **Catppuccin Mocha** dengan pemantau sistem (CPU, RAM, Disk, Network, Top Processes), ucapan greeting dinamis bahasa Indonesia, jam, dan random quotes motivasi harian.

---

## ✨ Fitur
- **Theme Palette:** Catppuccin Mocha (Base, Mauve, Blue, Teal, Green, Yellow, Red)
- **Greeting Otomatis:** Menyesuaikan waktu (Pagi/Siang/Malam) dan username sistem
- **Pemantau Sistem Lengkap:** CPU multi-core, CPU temp, RAM & Swap, Disk Root & Home, Network WiFi speed & SSID, Top 3 processes
- **Widget Quotes:** Menampilkan kutipan motivasi acak setiap 30 menit
- **Autostart Ready:** Kompatibel dengan KDE Plasma, GNOME, XFCE, dll.

---

## 📦 Prasyarat (Dependencies)

Sebelum memasang, pastikan paket `conky` dan font `Source Code Pro` sudah terpasang:

### openSUSE:
```bash
sudo zypper in conky source-code-pro-fonts
```

### Ubuntu / Debian:
```bash
sudo apt update && sudo apt install conky-all fonts-source-code-pro
```

### Arch Linux:
```bash
sudo pacman -S conky adobe-source-code-pro-fonts
```

### Fedora:
```bash
sudo dnf install conky adobe-source-code-pro-fonts
```

---

## 🚀 Cara Instalasi di Laptop Baru

1. **Clone repository:**
   ```bash
   git clone git@github.com:bagusnusantara/conky-config.git ~/git/conky-config
   cd ~/git/conky-config
   ```

2. **Jalankan script installer:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Jalankan Conky:**
   ```bash
   conky -c ~/.config/conky/conky.conf -d
   ```

---

## ⚙️ Penyesuaian Hardware (Jika Diperlukan)

Setiap laptop memiliki konfigurasi hardware yang berbeda. Jika ada data sensor yang tidak muncul di laptop baru, sesuaikan file `~/.config/conky/conky.conf`:

### 1. Interface WiFi
Script `install.sh` sudah mencoba mendeteksi nama interface wifi otomatis. Namun jika perlu disesuaikan manual, periksa nama interface wifi dengan:
```bash
ip link | grep -E "^[0-9]+: wl"
```
Lalu ganti kata `wlo1` di baris `# ─── NETWORK` dengan nama interface wifi Anda (misal `wlan0` atau `wlp2s0`).

### 2. Sensor Temperatur CPU (`hwmon`)
Untuk mengecek path sensor suhu:
```bash
for i in /sys/class/hwmon/hwmon*/temp*_label; do echo "$i: $(cat $i 2>/dev/null)"; done
```
atau dengan perintah `sensors`. Ganti `${hwmon 7 temp 1}` pada baris `Temp` sesuai index hwmon CPU laptop Anda (misal `${hwmon 1 temp 1}`).

### 3. Jumlah Core CPU
Sesuaikan baris `Core 1` sampai `Core 4` jika laptop Anda memiliki jumlah core yang berbeda.

---

## 🔄 Perintah Berguna
- **Jalankan di background:** `conky -c ~/.config/conky/conky.conf -d`
- **Restart / Reload:** `killall conky && conky -c ~/.config/conky/conky.conf -d`
- **Stop Conky:** `killall conky`
