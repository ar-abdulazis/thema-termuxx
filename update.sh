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

echo "[*] Sinkronisasi paket wajib Cybersmith..."
pkg update -y
pkg install -y "${PACKAGES[@]}"

echo "[*] Memastikan struktur folder modular..."
mkdir -p \
  "$PALETTE_DIR" \
  "$MEDIA_DIR"/{ascii,images,gifs,videos} \
  "$FONT_DIR" \
  "$BANNER_DIR"

echo "[*] Memperbarui palet warna di ~/.termux/palettes..."
for p in "${PALETTES[@]}"; do
  curl -fsSL "$REPO_RAW/palettes/$p" -o "$PALETTE_DIR/$p" || true
done

echo "[*] Mengunduh pembaruan ~/.zshrc..."
curl -fsSL "$REPO_RAW/.zshrc" -o "$HOME/.zshrc.update.tmp"
sed -i 's/\r$//' "$HOME/.zshrc.update.tmp"

if ! zsh -n "$HOME/.zshrc.update.tmp"; then
  echo "[✘] Sintaks ~/.zshrc baru tidak lolos zsh -n. File aktif dipertahankan."
  rm -f "$HOME/.zshrc.update.tmp"
  exit 1
fi

if [ -f "$HOME/.zshrc" ]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.cybersmith.bak"
fi
mv "$HOME/.zshrc.update.tmp" "$HOME/.zshrc"

if [ -x "$PREFIX/bin/termux-reload-settings" ]; then
  "$PREFIX/bin/termux-reload-settings" || true
fi

echo "[✔] Update Cybersmith selesai & tervalidasi (zsh -n OK)."
echo "[i] Cadangan sebelumnya tersimpan di ~/.zshrc.cybersmith.bak"
