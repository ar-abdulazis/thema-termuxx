#!/data/data/com.termux/files/usr/bin/bash

CYAN='\033[1;36m'
MAG='\033[1;35m'
GRN='\033[1;32m'
YEL='\033[1;33m'
RED='\033[1;31m'
NC='\033[0m'

REPO_RAW="https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main"
BAK_FILE="$HOME/.zshrc.cybersmith.bak"

echo -e "${MAG}╔══════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}   ⚡ INSTALLER THEMA-TERMUXx (CYBERSMITH EDITION) ⚡   ${NC}"
echo -e "${MAG}╚══════════════════════════════════════════════════════╝${NC}"

# 0. Cek Cadangan Lokal (Hemat Kuota)
if [ -f "$BAK_FILE" ]; then
  echo -e "\n${YEL}[!] Ditemukan cadangan lokal: ~/.zshrc.cybersmith.bak${NC}"
  echo -e "  ${GRN}[y]${NC} Pulihkan langsung dari cadangan lokal (Cepat & Hemat Kuota)."
  echo -e "  ${CYAN}[n]${NC} Lakukan instalasi bersih terbaru dari GitHub."
  read -p "Gunakan cadangan lokal? (y/n): " use_bak

  if [[ "$use_bak" == "y" || "$use_bak" == "Y" ]]; then
    echo -e "\n${GRN}[+] Memulihkan konfigurasi lokal...${NC}"
    mv "$BAK_FILE" "$HOME/.zshrc"
    [ -f "$HOME/.bashrc" ] && sed -i '/alias restore-thema=/d' "$HOME/.bashrc"
    mkdir -p "$HOME/.termux"
    [ ! -f "$HOME/.termux/colors.properties" ] && curl -fsSL "$REPO_RAW/colors.properties" -o "$HOME/.termux/colors.properties"
    [ ! -f "$HOME/.termux/termux.properties" ] && curl -fsSL "$REPO_RAW/termux.properties" -o "$HOME/.termux/termux.properties"
    [ ! -f "$HOME/.termux/font.ttf" ] && curl -fsSL "$REPO_RAW/font.ttf" -o "$HOME/.termux/font.ttf"
    chsh -s zsh
    termux-reload-settings
    echo -e "${GRN}[✔] Pemulihan selesai! Masuk ke Zsh...${NC}\n"
    exec zsh -l
  fi
fi

# 1. Update Sistem & Instal Semua Fasilitas Penunjang
echo -e "\n${YEL}[1/6] Memeriksa & menginstal seluruh fasilitas penunjang...${NC}"
pkg update -y && pkg upgrade -y

# Daftar lengkap kebutuhan tema:
# - Dasar & Scripting: git, curl, zsh, nano, python, tar
# - UI Interaktif & Animasi: fzf, gum
# - Utilitas Sistem & Banner: termux-api, ncurses-utils
PACKAGES=(git curl zsh nano python tar fzf gum termux-api ncurses-utils)
MISSING_PKGS=()

for pkg_name in "${PACKAGES[@]}"; do
  if ! dpkg -s "$pkg_name" &> /dev/null; then
    MISSING_PKGS+=("$pkg_name")
  fi
done

if [ ${#MISSING_PKGS[@]} -gt 0 ]; then
  echo -e "${YEL}      Menginstal paket: ${MISSING_PKGS[*]}...${NC}"
  pkg install -y "${MISSING_PKGS[@]}"
else
  echo -e "${GRN}[✔] Semua paket penunjang sudah terpasang lengkap!${NC}"
fi

# 2. Setup Izin Storage
if [ ! -d "$HOME/storage" ]; then
  echo -e "\n${YEL}[2/6] Meminta izin akses penyimpanan HP...${NC}"
  termux-setup-storage
  sleep 2
else
  echo -e "\n${GRN}[2/6] Akses penyimpanan sudah aktif.${NC}"
fi

# 3. Instal Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo -e "\n${YEL}[3/6] Menginstal Oh My Zsh...${NC}"
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo -e "\n${GRN}[3/6] Oh My Zsh sudah terpasang.${NC}"
fi

# 4. Instal Plugin Zsh
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
echo -e "\n${YEL}[4/6] Memasang plugin Zsh...${NC}"

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
  echo -e "${GRN}      Plugin zsh-autosuggestions sudah ada.${NC}"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
else
  echo -e "${GRN}      Plugin zsh-syntax-highlighting sudah ada.${NC}"
fi

# 5. Unduh Konfigurasi Terbaru dari GitHub
echo -e "\n${YEL}[5/6] Mengunduh konfigurasi terbaru Cybersmith...${NC}"
[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$HOME/.zshrc.bak_$(date +%Y%m%d)"
mkdir -p "$HOME/.termux"

curl -fsSL "$REPO_RAW/.zshrc" -o "$HOME/.zshrc"
curl -fsSL "$REPO_RAW/colors.properties" -o "$HOME/.termux/colors.properties"
curl -fsSL "$REPO_RAW/termux.properties" -o "$HOME/.termux/termux.properties"
curl -fsSL "$REPO_RAW/font.ttf" -o "$HOME/.termux/font.ttf"

# Hilangkan pesan MOTD bawaan agar banner tampil bersih
touch "$HOME/.hushlogin"

echo -e "${GRN}[✔] Seluruh berkas konfigurasi berhasil diterapkan!${NC}"

# 6. Verifikasi & Pindah Default Shell ke Zsh
echo -e "\n${YEL}[6/6] Menerapkan pengaturan akhir & mengaktifkan Zsh...${NC}"
if command -v zsh &> /dev/null; then
  chsh -s zsh
else
  echo -e "${RED}[✘] Zsh gagal terinstal! Mencoba instal ulang zsh...${NC}"
  pkg install -y zsh && chsh -s zsh
fi

termux-reload-settings

echo -e "\n${GRN}╔══════════════════════════════════════════════════════╗${NC}"
echo -e "${GRN}║  [✔] INSTALASI THEMA-TERMUXx SELESAI!                ║${NC}"
echo -e "${GRN}╚══════════════════════════════════════════════════════╝${NC}"
echo -e "${CYAN}Memulai ulang sesi terminal langsung ke Zsh...${NC}\n"

exec zsh -l
