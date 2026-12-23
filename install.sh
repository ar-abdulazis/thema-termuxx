#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main"
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
TERMUX_DIR="$HOME/.termux"
PALETTE_DIR="$TERMUX_DIR/palettes"
MEDIA_DIR="$TERMUX_DIR/media"
FONT_DIR="$TERMUX_DIR/fonts"
BANNER_DIR="$TERMUX_DIR/banners"

PACKAGES=(
  git curl zsh nano python tar fzf gum chafa termux-api
  coreutils ncurses ncurses-utils gawk sed grep which
)

PALETTES=(
  cyberfunk.colors
  matrix.colors
  amber.colors
  cyberblue.colors
)

echo "[*] Memperbarui repositori & paket Termux..."
pkg update -y
pkg upgrade -y

echo "[*] Menginstal dependensi inti Cybersmith..."
pkg install -y "${PACKAGES[@]}"

echo "[*] Menyiapkan struktur folder ~/.termux..."
mkdir -p \
  "$PALETTE_DIR" \
  "$MEDIA_DIR"/{ascii,images,gifs,videos} \
  "$FONT_DIR" \
  "$BANNER_DIR"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "[*] Menginstal Oh My Zsh..."
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" || true
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM/plugins"
[ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] || \
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions" || true
[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] || \
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" || true

echo "[*] Mengunduh palet warna bawaan..."
for p in "${PALETTES[@]}"; do
  curl -fsSL "$REPO_RAW/palettes/$p" -o "$PALETTE_DIR/$p" || true
done

echo "[*] Mengunduh dan memvalidasi ~/.zshrc..."
curl -fsSL "$REPO_RAW/.zshrc" -o "$HOME/.zshrc.new"
sed -i 's/\r$//' "$HOME/.zshrc.new"

if ! zsh -n "$HOME/.zshrc.new"; then
  echo "[✘] Validasi zsh -n gagal pada ~/.zshrc.new. Membatalkan penggantian."
  rm -f "$HOME/.zshrc.new"
  exit 1
fi

if [ -f "$HOME/.zshrc" ]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.cybersmith.bak"
fi
mv "$HOME/.zshrc.new" "$HOME/.zshrc"

touch "$HOME/.hushlogin"

if command -v chsh >/dev/null 2>&1; then
  chsh -s zsh || true
fi

if [ -x "$PREFIX/bin/termux-reload-settings" ]; then
  "$PREFIX/bin/termux-reload-settings" || true
fi

echo "[✔] Instalasi Cybersmith Neural Terminal selesai (zsh -n lolos)."
echo "[i] Jalankan 'exec zsh -l' untuk masuk ke sesi Zsh baru."
