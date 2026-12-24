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

echo "[*] Sinkronisasi paket inti Cybersmith..."
pkg update -y
pkg install -y "${PACKAGES[@]}"

echo "[*] Memastikan struktur folder modular..."
mkdir -p \
  "$PALETTE_DIR" \
  "$MEDIA_DIR"/{ascii,images,gifs,videos} \
  "$FONT_DIR" \
  "$BANNER_DIR"

echo "[*] Memperbarui palet warna..."
for p in "${PALETTES[@]}"; do
  curl -fsSL "$REPO_RAW/palettes/$p" -o "$PALETTE_DIR/$p" || true
done

echo "[*] Mengunduh pembaruan ~/.zshrc & validasi zsh -n..."
STAGING_RC="$HOME/.zshrc.update.$$"
curl -fsSL "$REPO_RAW/.zshrc" -o "$STAGING_RC"
tr -d '\r' < "$STAGING_RC" > "${STAGING_RC}.lf"
mv "${STAGING_RC}.lf" "$STAGING_RC"

if ! zsh -n "$STAGING_RC"; then
  echo "[✘] Pembaruan gagal lolos zsh -n. File aktif dipertahankan."
  rm -f "$STAGING_RC"
  exit 1
fi

if [ -f "$HOME/.zshrc" ]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.cybersmith.bak"
fi
mv "$STAGING_RC" "$HOME/.zshrc"

if [ -x "$PREFIX/bin/termux-reload-settings" ]; then
  "$PREFIX/bin/termux-reload-settings" || true
fi

echo "[✔] Update selesai & tervalidasi (zsh -n OK). Cadangan: ~/.zshrc.cybersmith.bak"
