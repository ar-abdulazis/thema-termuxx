 <div align="center">

# ⚡ THEMA-TERMUXX — ASCII: CYBERSMITH

**Custom Zsh Configuration & Cyberpunk Terminal Interface for Termux Android**

*Konfigurasi Zsh dan antarmuka terminal Cyberpunk kustom untuk Termux Android yang ringan, interaktif, dan presisi.*

</div>

<p align="center">
  <img src="CyberSmith.png" alt="Cybersmith Banner" width="300">
</p>

---

## 1. 🚪 Pintu Gerbang Informasi

Selamat datang di repositori **`thema-termuxx`**!

Project ini lahir dari eksperimen untuk menghadirkan antarmuka terminal Android (*Termux*) yang estetis dengan skema warna **Neon Cyberpunk**, namun tetap mengedepankan efisiensi kerja, keterbacaan data sistem secara real-time, manajemen tema interaktif, serta stabilitas navigasi untuk penggunaan sehari-hari.

### Spesifikasi Utama

| Komponen | Spesifikasi |
|---|---|
| Shell Framework | Zsh + Oh My Zsh |
| Interactive UI Engine | `fzf` & `gum` |
| Default Theme | Cybersmith Cyberfunk |
| Primary Color | Cyan `#05d9e8` |
| Secondary Color | Magenta `#ff2a6d` |
| Accent Color | Cyber Gold `#ffb000` |
| Target Platform | Termux on Android |
| Display Optimization | Portrait & Landscape |

---

## 2. 🚀 Panduan Instalasi & Konfigurasi

Tersedia dua metode instalasi: otomatis dan manual.

### 2.1 Metode Otomatis (Direkomendasikan)

Instalasi otomatis memungkinkan pengguna memasang seluruh konfigurasi melalui satu baris perintah.

Jalankan perintah berikut di terminal Termux:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main/install.sh)"
```

**Proses instalasi otomatis meliputi:**

1. Memeriksa cadangan lokal `~/.zshrc.cybersmith.bak` terlebih dahulu untuk mempercepat instalasi ulang dan menghemat kuota internet.
2. Memperbarui paket sistem Termux.
3. Memasang seluruh dependensi yang dibutuhkan:
   - `git`
   - `curl`
   - `zsh`
   - `nano`
   - `python`
   - `tar`
   - `fzf`
   - `gum`
   - `termux-api`
   - `ncurses-utils`
4. Mengonfigurasi Oh My Zsh beserta plugin pendukungnya.
5. Membuat file `.hushlogin`.
6. Mengunduh konfigurasi terbaru dari repositori GitHub.
7. Memverifikasi dan mengaktifkan Zsh melalui `exec zsh -l`.

### 2.2 Metode Manual (Opsional)

Bagi pengguna yang ingin memahami proses instalasi secara bertahap, konfigurasi dapat dilakukan secara manual.

**Langkah 1 — Perbarui sistem dan instal dependensi**

```bash
pkg update && pkg upgrade -y
pkg install git curl zsh nano python tar fzf gum termux-api ncurses-utils -y
```

**Langkah 2 — Berikan izin akses penyimpanan**

```bash
termux-setup-storage
```

**Langkah 3 — Unduh repositori**

```bash
git clone https://github.com/ar-abdulazis/thema-termuxx.git ~/thema-termuxx
```

**Langkah 4 — Salin konfigurasi ke direktori utama**

```bash
cp ~/thema-termuxx/.zshrc ~/
mkdir -p ~/.termux
cp ~/thema-termuxx/*.properties ~/thema-termuxx/font.ttf ~/.termux/ 2>/dev/null
touch ~/.hushlogin
```

**Langkah 5 — Aktifkan Zsh**

```bash
chsh -s zsh
termux-reload-settings
exec zsh -l
```

---

## 3. ⚡ Penjelasan Fitur & Pengoperasian

### 3.1 Neural Terminal Header v2.6 (Real-Time)

Banner ASCII kustom yang dilengkapi panel informasi sistem secara langsung.

Informasi yang ditampilkan meliputi:

- Storage perangkat (`/data`).
- Waktu dan tanggal.
- Persentase baterai.
- Uptime perangkat.
- Versi Python.
- Arsitektur CPU.

Sistem tata letak menggunakan format presisi agar bingkai kanan (`║`) tetap sejajar dan konsisten.

### 3.2 Shell Guard

Mekanisme perlindungan yang ditempatkan pada bagian awal `~/.zshrc`.

Fungsinya mencegah perintah khusus Zsh seperti `zle`, `bindkey`, dan `setopt` dieksekusi ketika file konfigurasi tidak sengaja dimuat melalui Bash.

### 3.3 Animated Startup (`gum spin`)

Menampilkan animasi loading interaktif ketika pertama kali membuka sesi terminal baru.

Dirancang agar tampilan lebih menarik tanpa membebani proses penyegaran layar berikutnya.

### 3.4 Interactive Theme & Font Switcher (`themes`)

Menu interaktif berbasis `gum` dan `fzf` untuk mengatur tampilan terminal.

**Pilihan skema warna:**

- Cyberfunk
- Matrix Green
- Amber Terminal
- Cyber Blue Deep

**Pilihan font kustom:**

- JetBrainsMono
- FiraCode
- Hack

Font tersedia melalui direktori `fonts/` di dalam repositori.

Pengguna dapat mengganti tema dan font melalui satu menu interaktif tanpa perlu mengedit konfigurasi secara manual.

### 3.5 Anti-Clear Header

Fungsi override pada perintah `clear` dan pintasan `Ctrl + L`.

Memungkinkan pengguna membersihkan area kerja terminal tanpa menghilangkan banner informasi pada bagian atas.

### 3.6 Safe Reset, Bash Bridge & Instant Restore

Sistem pemulihan konfigurasi yang dirancang untuk menjaga keamanan pengaturan pengguna.

Ketika menjalankan `reset-thema` atau `reset-termux`, pengguna dapat memilih untuk:

- Menyimpan cadangan konfigurasi Zsh ke `~/.zshrc.cybersmith.bak`.
- Menghapus konfigurasi secara permanen.
- Mengakses fungsi pemulihan melalui Bash menggunakan alias `restore-thema`.

**Mekanisme pemulihan:**

1. Proses reset dapat menyisipkan alias `restore-thema` secara otomatis ke dalam `~/.bashrc`.
2. Alias memungkinkan pengguna memulihkan konfigurasi tanpa harus masuk kembali ke Zsh.
3. Setelah konfigurasi berhasil dipulihkan, alias pemulihan dibersihkan secara otomatis dari `~/.bashrc`.

---

### 3.7 Ringkasan Shortcut (Aliases & Functions)

| Perintah / Alias | Fungsi | Keterangan |
|---|---|---|
| `themes` | Interactive Theme Switcher | Mengganti skema warna dan font terminal |
| `rc` / `zshrc` | `nano ~/.zshrc` | Mengedit konfigurasi Zsh |
| `rl` / `reload` | `source ~/.zshrc` | Memuat ulang konfigurasi terminal |
| `tc` / `termcolors` | `nano ~/.termux/colors.properties` | Mengedit warna Termux secara manual |
| `c` | `clear` | Membersihkan layar bawah dan mencetak ulang header |
| `sd` | `cd /sdcard` | Berpindah ke penyimpanan internal |
| `dl` | `cd /sdcard/Download` | Membuka folder Download |
| `up` | `pkg update && pkg upgrade -y` | Memperbarui paket Termux |
| `update-thema` | Menjalankan `update.sh` | Memperbarui tema dari GitHub |
| `reset-thema` | Menjalankan `uninstall.sh` | Mereset konfigurasi tema |
| `restore-thema` | Bash Restore Function | Memulihkan konfigurasi dari cadangan lokal |
| `backup-termux` | Archive Function | Mengarsipkan `.zshrc` dan `.termux` |
| `restore-termux` | Extract Archive Function | Memulihkan konfigurasi dari arsip `.tar.gz` |

---

## 4. 🛠️ Pemecahan Masalah (Troubleshooting)

### 4.1 Status Baterai (`🔋 BATT`) Menampilkan `N/A`

**Penyebab:**

- Paket `termux-api` belum terinstal.
- Aplikasi pendamping Termux:API belum terpasang.
- Izin akses baterai belum diberikan.

**Solusi:**

```bash
pkg install termux-api -y
```

Pastikan aplikasi Termux:API juga sudah terpasang pada Android dan memiliki izin yang diperlukan.

### 4.2 Menu `themes` atau Animasi Tidak Muncul

**Penyebab:**

Dependensi `gum` dan `fzf` belum terpasang.

**Solusi:**

```bash
pkg install gum fzf -y
```

### 4.3 Error `zle`, `bindkey`, atau `setopt` Saat Memuat `.zshrc` di Bash

**Penyebab:**

Terminal masih menggunakan Bash ketika konfigurasi Zsh dijalankan.

**Solusi:**

Shell Guard akan menghentikan eksekusi perintah Zsh secara aman.

Masuk ke Zsh menggunakan:

```bash
zsh
```

Pastikan Zsh menjadi default shell:

```bash
chsh -s zsh
```

### 4.4 Error `parse error` Setelah Copy-Paste `.zshrc`

**Penyebab:**

Karakter spasi tersembunyi (*non-breaking space*) atau karakter khusus ikut tersalin dari browser.

**Solusi:**

Unduh ulang konfigurasi asli melalui:

```bash
update-thema
```

Kemudian periksa sintaks:

```bash
zsh -n ~/.zshrc
```

### 4.5 Kembali ke Tema Cybersmith Setelah Menjalankan `reset-thema`

**Penyebab:**

Skrip dijalankan sebagai proses Bash baru (*child process*) tanpa menggantikan sesi Zsh sebelumnya.

**Solusi:**

Pastikan alias reset menggunakan awalan `exec`:

```bash
exec bash -c "..."
```

Dengan demikian, sesi Zsh lama digantikan oleh proses Bash yang baru.

---

## 5. 📜 Lisensi & Hak Cipta

Project **`thema-termuxx`** dikembangkan dengan semangat berbagi ilmu, eksplorasi teknologi, dan pembelajaran bersama.

Konfigurasi ini ditujukan untuk penggunaan, pembelajaran, pengembangan, dan modifikasi sesuai kebutuhan pengguna.

Pengguna yang ingin mendistribusikan ulang atau mengembangkan project ini diharapkan tetap menghargai kontribusi pembuat dan mencantumkan atribusi yang sesuai.

---

## 6. 🤝 Kontak & Kontribusi

Kami terbuka terhadap masukan, ide pengembangan, laporan bug, dan kontribusi yang dapat meningkatkan kualitas project.

- **Creator:** ar.abdulazis
- **GitHub Repository:** [github.com/ar-abdulazis/thema-termuxx](https://github.com/ar-abdulazis/thema-termuxx)

---

## 👤 Profil Pembuat

> **NAMA:** ar.abdulazis  
>
> **STATUS:** Pembelajar Seumur Hidup & Penggagas Ide  
>
> **MESIN:** Digerakkan Ide, Dibantu AI  
>
> **HAK CIPTA:** Milik Allah Semata, kita mah bukan siapa-siapa.
>
> *"Bukan ahli, cuma hamba yang sedang menjemput ilmu dan skill agar bermanfaat bagi diri, sesama, dan lingkungan."*

---

<p align="center">

**Dibuat dengan ⚡ dan dedikasi penuh di ekosistem Termux Android.**

*Terima kasih telah berkunjung. Semoga bermanfaat!*

</p>

