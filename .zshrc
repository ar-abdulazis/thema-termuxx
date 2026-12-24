# ==========================================
# PATH & SHELL GUARD (Mencegah eksekusi di Bash & PATH hilang)
# ==========================================
export PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
case ":$PATH:" in
  *":$PREFIX/bin:"*) ;;
  *) export PATH="$PREFIX/bin:$PREFIX/bin/applets:$PATH" ;;
esac

if [ -z "$ZSH_VERSION" ]; then
  printf '%b\n' "\e[1;33m[!] Konfigurasi Cybersmith membutuhkan Zsh. Ketik 'zsh' untuk masuk.\e[0m"
  return 0 2>/dev/null || exit 0
fi

zmodload -i zsh/datetime 2>/dev/null

# ==========================================
# CYBERSMITH - NEURAL TERMINAL v2.6
# ==========================================

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

if [ -s "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
  case ":$PATH:" in
    *":$PREFIX/bin:"*) ;;
    *) export PATH="$PREFIX/bin:$PREFIX/bin/applets:$PATH" ;;
  esac
fi

# ==========================================
# PATH MEDIA, BANNER, PALETTES & FONTS
# ==========================================

BANNER_MODE_FILE="$HOME/.termux/banner_mode"
BANNER_MEDIA_FILE="$HOME/.termux/banner_media"
BANNER_MEDIA_DIR="$HOME/.termux/media"
PALETTE_DIR="$HOME/.termux/palettes"
FONT_DIRS=("$HOME/.termux/fonts" "$HOME/thema-termuxx/fonts")

mkdir -p "$BANNER_MEDIA_DIR"/{ascii,images,gifs,videos} "$PALETTE_DIR" "$HOME/.termux/fonts" "$HOME/.termux/banners"

if [ -z "$CYBERSMITH_BANNER" ] && [ -f "$BANNER_MODE_FILE" ]; then
  export CYBERSMITH_BANNER="$(cat "$BANNER_MODE_FILE" 2>/dev/null)"
fi

# ==========================================
# 1. BINARY GUARD, HEADER, NAVBAR & INFO
# ==========================================

unalias menu help banner-mode 2>/dev/null

cybersmith_has_bin() {
  local bin="$1"
  [ -x "$PREFIX/bin/$bin" ] || [ -x "$PREFIX/bin/applets/$bin" ]
}

cybersmith_bin_path() {
  local bin="$1"
  if [ -x "$PREFIX/bin/$bin" ]; then
    printf '%s' "$PREFIX/bin/$bin"
  elif [ -x "$PREFIX/bin/applets/$bin" ]; then
    printf '%s' "$PREFIX/bin/applets/$bin"
  else
    return 1
  fi
}

cybersmith_clear_screen() {
  if [ -x "$PREFIX/bin/clear" ]; then
    "$PREFIX/bin/clear"
  else
    printf '\e[H\e[2J\e[3J'
  fi
}

cybersmith_render_media_file() {
  local kind="$1"
  local path="$2"
  local animate="${3:-no}"

  [ -f "$path" ] || return 1

  case "$kind" in
    ascii)
      cat "$path"
      ;;
    image)
      if cybersmith_has_bin "chafa"; then
        "$(cybersmith_bin_path chafa)" --size=56x14 "$path"
      else
        printf '%b\n' "\e[1;33m[!] Install chafa: pkg install chafa -y\e[0m"
      fi
      ;;
    gif)
      if cybersmith_has_bin "chafa"; then
        if [ "$animate" = "yes" ]; then
          "$(cybersmith_bin_path chafa)" --size=56x14 --animate=on --duration=4 "$path"
        else
          "$(cybersmith_bin_path chafa)" --size=56x14 --animate=off "$path"
        fi
      else
        printf '%b\n' "\e[1;33m[!] Install chafa: pkg install chafa -y\e[0m"
      fi
      ;;
    video)
      printf '%b\n' "\e[1;33m  [VIDEO AKTIF] $(basename "$path") — buka via banner-mode atau termux-open\e[0m"
      ;;
  esac
}

cybersmith_banner_art() {
  if [ -f "$BANNER_MEDIA_FILE" ]; then
    local saved_kind saved_path
    saved_kind=$(cut -d'|' -f1 "$BANNER_MEDIA_FILE")
    saved_path=$(cut -d'|' -f2- "$BANNER_MEDIA_FILE")
    if [ -n "$saved_kind" ] && [ -f "$saved_path" ]; then
      cybersmith_render_media_file "$saved_kind" "$saved_path" "no"
      return 0
    fi
  fi

  local mode="${CYBERSMITH_BANNER:-cybersmith}"
  local C_CYAN='\e[1;36m' C_MAG='\e[1;35m' C_YEL='\e[1;33m' C_GRN='\e[1;32m' C_RST='\e[0m'
  local BANNER_DIR="$HOME/.termux/banners"

  if [ -f "$BANNER_DIR/${mode}.ans" ]; then
    cat "$BANNER_DIR/${mode}.ans"
    return 0
  fi

  case "$mode" in
    pixel)
      printf '%b\n' \
        "${C_MAG}  ███╗   ██╗███████╗██╗   ██╗██████╗  ██████╗ ███████╗${C_RST}" \
        "${C_CYAN}  ████╗  ██║██╔════╝██║   ██║██╔══██╗██╔═══██╗██╔════╝${C_RST}" \
        "${C_YEL}  ██╔██╗ ██║█████╗  ██║   ██║██████╔╝██║   ██║███████╗${C_RST}" \
        "${C_GRN}  ██║╚██╗██║██╔══╝  ██║   ██║██╔══██╗██║   ██║╚════██║${C_RST}" \
        "${C_MAG}  ██║ ╚████║███████╗╚██████╔╝██║  ██║╚██████╔╝███████║${C_RST}"
      ;;
    minimal)
      printf '%b\n' "${C_CYAN}  ⚡ CYBERSMITH // TERMUX WORKSPACE${C_RST}"
      ;;
    *)
      printf '%b\n' \
        "${C_CYAN}   ______       __            _____           _ __  __  ${C_RST}" \
        "${C_CYAN}  / ____/_   __/ /_  ___  _____ / ___/____ ___  (_)/ /_/ /_ ${C_RST}" \
        "${C_MAG} / /   / / / / __ \/ _ \/ ___/ \\__ \\/ __ \`__ \\/ / __/ __ \\${C_RST}" \
        "${C_MAG}/ /___/ /_/ / /_/ /  __/ /    ___/ / / / / / / /_/ / / /${C_RST}" \
        "${C_YEL}\\____/\\__, /_.___/\\___/_/    /____/_/ /_/ /_/_/\\__/_/ /_/ ${C_RST}" \
        "${C_YEL}     /____/                      // NEURAL TERMINAL v2.6${C_RST}"
      ;;
  esac
}

cybersmith_navbar() {
  local C_CYAN='\e[1;36m' C_MAG='\e[1;35m' C_YEL='\e[1;33m' C_GRN='\e[1;32m' C_RED='\e[1;31m' C_RST='\e[0m'
  printf '%b\n' "${C_CYAN}┌─[ NAV ]────────────────────────────────────────────────┐${C_RST}"
  printf "${C_CYAN}│${C_RST} ${C_MAG}%-6s${C_RST} %-10s ${C_CYAN}│${C_RST} ${C_YEL}%-4s${C_RST} %-10s ${C_CYAN}│${C_RST} ${C_GRN}%-4s${C_RST} %-7s ${C_CYAN}│${C_RST}\n" "themes" "Warna/Font" "menu" "Hub" "help" "Panduan"
  printf "${C_CYAN}│${C_RST} ${C_CYAN}%-11s${C_RST} %-5s ${C_CYAN}│${C_RST} ${C_GRN}%-5s${C_RST} %-10s ${C_CYAN}│${C_RST} ${C_RED}%-11s${C_RST}     ${C_CYAN}│${C_RST}\n" "banner-mode" "Art" "rc/rl" "Zsh" "reset-thema"
  printf '%b\n' "${C_CYAN}├────────────────────────────────────────────────────────┤${C_RST}"
  printf "${C_CYAN}│${C_RST} %-54s ${C_CYAN}│${C_RST}\n" "Tip: Termux = Linux CLI + Git/Python/SSH. Ketik help"
  printf '%b\n' "${C_CYAN}└────────────────────────────────────────────────────────┘${C_RST}"
}

cybersmith_header() {
  local C_CYAN='\e[1;36m' C_MAG='\e[1;35m' C_YEL='\e[1;33m' C_GRN='\e[1;32m' C_RST='\e[0m'

  local RT_TIME RT_DATE
  if cybersmith_has_bin "date"; then
    local date_bin
    date_bin=$(cybersmith_bin_path date)
    RT_TIME=$("$date_bin" '+%H:%M:%S')
    RT_DATE=$("$date_bin" '+%d %b %Y')
  else
    strftime -s RT_TIME '%H:%M:%S' "$EPOCHSECONDS" 2>/dev/null || RT_TIME="N/A"
    strftime -s RT_DATE '%d %b %Y' "$EPOCHSECONDS" 2>/dev/null || RT_DATE="N/A"
  fi

  local RT_STORAGE="N/A"
  if cybersmith_has_bin "df" && cybersmith_has_bin "awk"; then
    RT_STORAGE=$("$(cybersmith_bin_path df)" -h /data 2>/dev/null | "$(cybersmith_bin_path awk)" 'NR==2 {print $4 "/" $2}')
  fi

  local RT_UPTIME="N/A"
  if cybersmith_has_bin "uptime" && cybersmith_has_bin "sed"; then
    RT_UPTIME=$("$(cybersmith_bin_path uptime)" 2>/dev/null | "$(cybersmith_bin_path sed)" 's/.*up \([^,]*\), .*/\1/')
  fi

  local RT_PY="No Py"
  if cybersmith_has_bin "python" && cybersmith_has_bin "awk"; then
    RT_PY=$("$(cybersmith_bin_path python)" --version 2>/dev/null | "$(cybersmith_bin_path awk)" '{print "Py " $2}')
    [ -z "$RT_PY" ] && RT_PY="No Py"
  fi

  local RT_ARCH="${CPUTYPE:-N/A}"
  if cybersmith_has_bin "uname"; then
    RT_ARCH=$("$(cybersmith_bin_path uname)" -m)
  fi

  local RT_BATTERY="N/A"
  if cybersmith_has_bin "termux-battery-status"; then
    local b_raw b_pct=""
    b_raw=$("$(cybersmith_bin_path termux-battery-status)" 2>/dev/null)
    if cybersmith_has_bin "grep"; then
      local grep_bin
      grep_bin=$(cybersmith_bin_path grep)
      b_pct=$(printf '%s' "$b_raw" | "$grep_bin" -o '"percentage":[0-9]*' | "$grep_bin" -o '[0-9]*' | head -n 1)
    elif cybersmith_has_bin "sed"; then
      b_pct=$(printf '%s' "$b_raw" | "$(cybersmith_bin_path sed)" -n 's/.*"percentage":\([0-9]*\).*/\1/p' | head -n 1)
    fi
    [ -n "$b_pct" ] && RT_BATTERY="${b_pct}%"
  fi

  printf '%b\n' "${C_MAG}╔════════════════════════════════════════════════════════╗${C_RST}"
  cybersmith_banner_art
  printf '%b\n' "${C_MAG}╠════════════════════════════════════════════════════════╣${C_RST}"
  printf "${C_MAG}║${C_RST} ${C_CYAN}⚡ SYS  :${C_RST} %-16s ${C_CYAN}🕒 TIME  :${C_RST} ${C_YEL}%-15s${C_RST} ${C_MAG}║${C_RST}\n" "Termux" "$RT_TIME"
  printf "${C_MAG}║${C_RST} ${C_CYAN}💾 DISK :${C_RST} %-16s ${C_CYAN}📅 DATE  :${C_RST} ${C_YEL}%-15s${C_RST} ${C_MAG}║${C_RST}\n" "$RT_STORAGE" "$RT_DATE"
  printf "${C_MAG}║${C_RST} ${C_CYAN}🔋 BATT :${C_RST} %-16s ${C_CYAN}⏱️ UPTIME:${C_RST} ${C_YEL}%-15s${C_RST} ${C_MAG}║${C_RST}\n" "$RT_BATTERY" "$RT_UPTIME"
  printf "${C_MAG}║${C_RST} ${C_CYAN}🔧 ENV  :${C_RST} ${C_GRN}%-16s${C_RST} ${C_CYAN}📡 NODE  :${C_RST} ${C_YEL}%-15s${C_RST} ${C_MAG}║${C_RST}\n" "$RT_PY" "$RT_ARCH"
  printf '%b\n' "${C_MAG}╚════════════════════════════════════════════════════════╝${C_RST}"
  cybersmith_navbar
  printf '\n'
}

# ==========================================
# 1B. BANNER MODE, IMPORT, MENU & HELP
# ==========================================

banner-mode() {
  export PATH="$PREFIX/bin:$PREFIX/bin/applets:$PATH"
  local entries=()
  local f

  for f in "$BANNER_MEDIA_DIR"/ascii/*(N); do
    [ -f "$f" ] && entries+=("ascii|${f}")
  done
  for f in "$BANNER_MEDIA_DIR"/images/*(N); do
    [ -f "$f" ] && entries+=("image|${f}")
  done
  for f in "$BANNER_MEDIA_DIR"/gifs/*(N); do
    [ -f "$f" ] && entries+=("gif|${f}")
  done
  for f in "$BANNER_MEDIA_DIR"/videos/*(N); do
    [ -f "$f" ] && entries+=("video|${f}")
  done

  local display_list=(
    "preset: cybersmith (ASCII default)"
    "preset: pixel (Block pixel art)"
    "preset: minimal (Ringkas hemat ruang)"
    "preset: random (Acak tiap buka terminal)"
    "reset: Kembali ke preset bawaan"
  )

  local item kind path
  for item in "${entries[@]}"; do
    kind="${item%%|*}"
    path="${item#*|}"
    display_list+=("[${kind}] $(basename "$path")")
  done

  local pick=""
  if cybersmith_has_bin "gum"; then
    pick=$(printf '%s\n' "${display_list[@]}" | "$(cybersmith_bin_path gum)" choose --header="Pilih visual header dari ~/.termux/media/")
  else
    select pick in "${display_list[@]}"; do break; done
  fi
  [ -z "$pick" ] && return 0

  case "$pick" in
    *"cybersmith (ASCII default)"*)
      rm -f "$BANNER_MEDIA_FILE" 2>/dev/null
      export CYBERSMITH_BANNER="cybersmith"
      printf '%s\n' "cybersmith" > "$BANNER_MODE_FILE"
      cybersmith_clear_screen
      cybersmith_header
      return 0
      ;;
    *"pixel (Block pixel art)"*)
      rm -f "$BANNER_MEDIA_FILE" 2>/dev/null
      export CYBERSMITH_BANNER="pixel"
      printf '%s\n' "pixel" > "$BANNER_MODE_FILE"
      cybersmith_clear_screen
      cybersmith_header
      return 0
      ;;
    *"minimal (Ringkas hemat ruang)"*)
      rm -f "$BANNER_MEDIA_FILE" 2>/dev/null
      export CYBERSMITH_BANNER="minimal"
      printf '%s\n' "minimal" > "$BANNER_MODE_FILE"
      cybersmith_clear_screen
      cybersmith_header
      return 0
      ;;
    *"random (Acak tiap buka terminal)"*)
      rm -f "$BANNER_MEDIA_FILE" 2>/dev/null
      local pool=(cybersmith pixel minimal)
      export CYBERSMITH_BANNER="${pool[$((RANDOM % ${#pool[@]} + 1))]}"
      printf '%s\n' "random" > "$BANNER_MODE_FILE"
      cybersmith_clear_screen
      cybersmith_header
      return 0
      ;;
    *"Kembali ke preset bawaan"*)
      rm -f "$BANNER_MEDIA_FILE" 2>/dev/null
      cybersmith_clear_screen
      cybersmith_header
      return 0
      ;;
  esac

  for item in "${entries[@]}"; do
    kind="${item%%|*}"
    path="${item#*|}"
    if [ "$pick" = "[${kind}] $(basename "$path")" ]; then
      printf '%s\n' "${kind}|${path}" > "$BANNER_MEDIA_FILE"
      if [ "$kind" = "gif" ]; then
        cybersmith_render_media_file "gif" "$path" "yes"
      elif [ "$kind" = "video" ]; then
        if cybersmith_has_bin "termux-open"; then
          "$(cybersmith_bin_path termux-open)" "$path"
        else
          printf '%b\n' "\e[1;33m[!] Video tersimpan: $path\e[0m"
        fi
      fi
      cybersmith_clear_screen
      cybersmith_header
      return 0
    fi
  done
}

import-media() {
  local src_dir="/sdcard/Download"
  local move_mode=0
  local target=""

  while [ $# -gt 0 ]; do
    case "$1" in
      --move|-m) move_mode=1 ;;
      *)         target="$1" ;;
    esac
    shift
  done

  if [ ! -d "$src_dir" ]; then
    printf '%b\n' "\e[1;31m[✘] Folder $src_dir belum tersedia. Jalankan termux-setup-storage.\e[0m"
    return 1
  fi

  mkdir -p "$BANNER_MEDIA_DIR"/{ascii,images,gifs,videos} "$HOME/.termux/fonts"

  local files=()
  if [ -n "$target" ]; then
    if [ -f "$target" ]; then
      files=("$target")
    elif [ -f "$src_dir/$target" ]; then
      files=("$src_dir/$target")
    else
      printf '%b\n' "\e[1;31m[✘] File tidak ditemukan: $target\e[0m"
      return 1
    fi
  else
    local candidates=()
    local f
    for f in "$src_dir"/*(N); do
      [ -f "$f" ] || continue
      case "${f:l}" in
        *.txt|*.ans|*.asc|*.png|*.jpg|*.jpeg|*.webp|*.gif|*.mp4|*.mkv|*.webm|*.mov|*.ttf|*.otf)
          candidates+=("$(basename "$f")")
          ;;
      esac
    done

    if [ ${#candidates[@]} -eq 0 ]; then
      printf '%b\n' "\e[1;33m[!] Tidak ada file media/font yang cocok di $src_dir.\e[0m"
      return 1
    fi

    local picked=""
    if cybersmith_has_bin "gum"; then
      picked=$(printf '%s\n' "${candidates[@]}" | "$(cybersmith_bin_path gum)" choose --no-limit --header="Pilih file untuk diimpor dari Download")
    elif cybersmith_has_bin "fzf"; then
      picked=$(printf '%s\n' "${candidates[@]}" | "$(cybersmith_bin_path fzf)" --multi --prompt="Import> ")
    else
      select picked in "${candidates[@]}"; do break; done
    fi

    [ -z "$picked" ] && return 0
    local name
    while IFS= read -r name; do
      [ -n "$name" ] && files+=("$src_dir/$name")
    done <<< "$picked"
  fi

  local f ext dest reload_font=0
  for f in "${files[@]}"; do
    ext="${f##*.}"
    ext="${ext:l}"
    case "$ext" in
      txt|ans|asc)       dest="$BANNER_MEDIA_DIR/ascii/" ;;
      png|jpg|jpeg|webp) dest="$BANNER_MEDIA_DIR/images/" ;;
      gif)               dest="$BANNER_MEDIA_DIR/gifs/" ;;
      mp4|mkv|webm|mov)  dest="$BANNER_MEDIA_DIR/videos/" ;;
      ttf|otf)
        dest="$HOME/.termux/fonts/"
        cp -f "$f" "$HOME/.termux/font.ttf"
        reload_font=1
        ;;
      *)
        printf '%b\n' "\e[1;33m[!] Dilewati (format belum didukung): $(basename "$f")\e[0m"
        continue
        ;;
    esac

    if [ "$move_mode" -eq 1 ]; then
      mv -f "$f" "$dest"
      printf '%b\n' "\e[1;32m[✔] Dipindah: $(basename "$f") -> $dest\e[0m"
    else
      cp -f "$f" "$dest"
      printf '%b\n' "\e[1;32m[✔] Disalin : $(basename "$f") -> $dest\e[0m"
    fi
  done

  if [ "$reload_font" -eq 1 ] && cybersmith_has_bin "termux-reload-settings"; then
    "$(cybersmith_bin_path termux-reload-settings)"
  fi
}

help() {
  printf '%b\n' "\e[1;36m╔════════════════════════════════════════════════════════╗\e[0m"
  printf '%b\n' "\e[1;35m   ⚡ PANDUAN MAKSIMAL TERMUX + CYBERSMITH              \e[0m"
  printf '%b\n' "\e[1;36m╚════════════════════════════════════════════════════════╝\e[0m"
  printf '%b\n' "\e[1;33m[Fungsi & Kegunaan Termux]\e[0m"
  printf '  • Lab CLI Linux di HP: Git, Python/Node, SSH, curl, automasi.\n'
  printf '  • Akses storage aman: pakai '\''sd'\'' (/sdcard) & '\''dl'\'' (Download).\n'
  printf '  • Integrasi Android: termux-api (baterai, clipboard, notif).\n'
  printf '%b\n' "\n\e[1;33m[Paket Wajib Instalasi Awal]\e[0m"
  printf '  pkg install -y coreutils ncurses ncurses-utils gawk sed grep which zsh git curl chafa gum fzf termux-api\n'
  printf '%b\n' "\n\e[1;33m[Folder Media, Palet & Font]\e[0m"
  printf '  • Media header : ~/.termux/media/{ascii,images,gifs,videos}\n'
  printf '  • Palet warna  : ~/.termux/palettes/*.colors\n'
  printf '  • Font lokal   : ~/.termux/fonts/ atau ~/thema-termuxx/fonts/\n'
  printf '%b\n' "\n\e[1;33m[Alias & Perintah Utama]\e[0m"
  printf '  menu / themes / banner-mode / import-media / rc / rl / c / sd / dl / up\n'
  printf '  backup-termux / restore-termux / update-thema / reset-thema / restore-thema\n'
}

menu() {
  if ! cybersmith_has_bin "gum"; then
    help
    return 0
  fi

  local PICK
  PICK=$("$(cybersmith_bin_path gum)" choose \
    "🎨 themes         — Ganti warna & font" \
    "🖼️  banner-mode    — Ganti visual header" \
    "📥 import-media   — Impor aset dari Download" \
    "📖 help           — Lihat panduan & cheatsheet" \
    "✏️  rc             — Edit ~/.zshrc" \
    "🔄 rl             — Reload ~/.zshrc" \
    "📦 up             — Update & upgrade paket" \
    "💾 backup-termux  — Backup ke Download/Termux_Backup" \
    "♻️  restore-termux — Restore arsip terbaru" \
    "⬆️  update-thema   — Update tema dari GitHub" \
    "🛡️  reset-thema    — Reset ke Bash (simpan/hapus bak)" \
    "🧪 zsh -n         — Audit sintaks ~/.zshrc" \
    "❌ Keluar")

  case "$PICK" in
    *"themes"*)         themes ;;
    *"banner-mode"*)    banner-mode ;;
    *"import-media"*)   import-media ;;
    *"help"*)           help ;;
    *"rc "*)            rc ;;
    *"rl "*)            rl ;;
    *"up "*)            up ;;
    *"backup-termux"*)  backup-termux ;;
    *"restore-termux"*) restore-termux ;;
    *"update-thema"*)   update-thema ;;
    *"reset-thema"*)    reset-thema ;;
    *"zsh -n"*)         zsh -n ~/.zshrc && printf '%b\n' "\e[1;32m[✔] Sintaks ~/.zshrc bersih.\e[0m" ;;
    *)                  return 0 ;;
  esac
}

# ==========================================
# 2. ANIMASI STARTUP & PENGATURAN CLEAR
# ==========================================

if [ -z "$CYBERSMITH_LOADED" ]; then
  export CYBERSMITH_LOADED="1"
  cybersmith_clear_screen
  if cybersmith_has_bin "gum"; then
    "$(cybersmith_bin_path gum)" spin --spinner.foreground="cyan" --title="Initializing Cybersmith Neural Link..." -- sleep 0.8
  fi
fi

cybersmith_clear_screen
cybersmith_header

unalias clear 2>/dev/null

clear() {
  cybersmith_clear_screen
  cybersmith_header
}

cybersmith-clear-widget() {
  clear
  zle reset-prompt
}
zle -N cybersmith-clear-widget
bindkey '^L' cybersmith-clear-widget

# ==========================================
# 3. PROMPT & GIT VCS INFO
# ==========================================

setopt PROMPT_SUBST
autoload -Uz vcs_info
autoload -Uz add-zsh-hook
precmd_vcs_info() { vcs_info }
add-zsh-hook precmd precmd_vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr '*'
zstyle ':vcs_info:*' stagedstr '+'
zstyle ':vcs_info:git:*' formats ' %F{magenta}(git:%b%u%c)%f'

PROMPT=$'%F{cyan}┌─[%f%F{yellow}%*%f%F{cyan}]─[%f%F{green}%~%f%F{cyan}]%f${vcs_info_msg_0_}\n%F{cyan}└─▶%f '

# ==========================================
# 4. CUSTOM ALIASES
# ==========================================

alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lah --color=auto'
alias c='clear'
alias sd='cd /sdcard'
alias dl='cd /sdcard/Download'
alias rc='nano ~/.zshrc'
alias rl='source ~/.zshrc'
alias tc='nano ~/.termux/colors.properties'
alias zshrc='nano ~/.zshrc'
alias reload='source ~/.zshrc'
alias termcolors='nano ~/.termux/colors.properties'
alias up='pkg update && pkg upgrade -y'
alias ins='pkg install'
alias py='python'
alias pyhttp='python -m http.server 8080'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --all'
alias dotfiles='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
alias update-thema='exec bash -c "$(curl -fsSL https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main/update.sh)"'
alias reset-thema='exec bash -c "$(curl -fsSL https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main/uninstall.sh)"'

# ==========================================
# 5. INTERACTIVE THEME & FONT SELECTOR (FZF & GUM)
# ==========================================

themes() {
  if ! cybersmith_has_bin "gum" || ! cybersmith_has_bin "fzf"; then
    printf '%b\n' "\e[1;33m[!] Menginstal 'gum' & 'fzf' untuk menu interaktif...\e[0m"
    pkg install gum fzf -y
  fi

  local gum_bin
  gum_bin=$(cybersmith_bin_path gum)

  local MAIN_CHOICE
  MAIN_CHOICE=$("$gum_bin" choose \
    "🎨 Ubah Skema Warna Terminal" \
    "🔤 Ubah Jenis Font Terminal" \
    "❌ Batalkan")

  case "$MAIN_CHOICE" in
    *"Ubah Skema Warna Terminal"*)
      local palette_files=("$PALETTE_DIR"/*.colors(N))
      if [ ${#palette_files[@]} -gt 0 ]; then
        local p_labels=()
        local pf
        for pf in "${palette_files[@]}"; do
          p_labels+=("$(basename "$pf" .colors)")
        done
        p_labels+=("⬅️ Kembali")

        local P_PICK
        P_PICK=$(printf '%s\n' "${p_labels[@]}" | "$gum_bin" choose --header="Pilih skema warna (~/.termux/palettes)")
        [[ -z "$P_PICK" || "$P_PICK" == *"Kembali"* ]] && return
        cp "$PALETTE_DIR/${P_PICK}.colors" ~/.termux/colors.properties
      else
        local COLOR_CHOICE
        COLOR_CHOICE=$("$gum_bin" choose \
          "⚡ Cybersmith Cyberfunk (Cyan & Magenta)" \
          "🔋 Matrix Green (Classic Hacker)" \
          "🔥 Amber Terminal (Retro Fallout Style)" \
          "❄️ Cyber Blue Deep" \
          "⬅️ Kembali")

        case "$COLOR_CHOICE" in
          *"Cyberfunk"*)
            printf '%s\n' \
              "background=#0f0e17" "foreground=#05d9e8" "cursor=#ff2a6d" \
              "color0=#1b1a29" "color1=#ff2a6d" "color2=#00ff66" "color3=#ffb000" \
              "color4=#05d9e8" "color5=#b57edd" "color6=#799fff" "color7=#fffffe" \
              "color8=#7f7f8a" "color9=#ff5c8d" "color10=#33ff88" "color11=#ffc44d" \
              "color12=#33e1ee" "color13=#cbb2ed" "color14=#9cbaff" "color15=#ffffff" \
              > ~/.termux/colors.properties
            ;;
          *"Matrix Green"*)
            printf '%s\n' \
              "background=#0d0d0d" "foreground=#00ff66" "cursor=#00ff66" \
              "color0=#1a1a1a" "color1=#ff0033" "color2=#00ff66" "color3=#ffb000" \
              "color4=#0080ff" "color5=#cc00ff" "color6=#00ffff" "color7=#ffffff" \
              "color8=#666666" "color9=#ff3366" "color10=#33ff88" "color11=#ffc44d" \
              "color12=#3399ff" "color13=#e64dff" "color14=#80ffff" "color15=#ffffff" \
              > ~/.termux/colors.properties
            ;;
          *"Amber Terminal"*)
            printf '%s\n' \
              "background=#14120f" "foreground=#ffb000" "cursor=#ffb000" \
              "color0=#26221c" "color1=#ff4500" "color2=#99cc00" "color3=#ffb000" \
              "color4=#3366cc" "color5=#9933cc" "color6=#00cccc" "color7=#ffeedd" \
              "color8=#665c54" "color9=#ff6633" "color10=#b3ff33" "color11=#ffc740" \
              "color12=#5c85d6" "color13=#b366ff" "color14=#33cccc" "color15=#ffffff" \
              > ~/.termux/colors.properties
            ;;
          *"Cyber Blue Deep"*)
            printf '%s\n' \
              "background=#0b1329" "foreground=#799fff" "cursor=#05d9e8" \
              "color0=#121d3b" "color1=#ff2a6d" "color2=#00ffcc" "color3=#ffb000" \
              "color4=#3366ff" "color5=#b57edd" "color6=#05d9e8" "color7=#ffffff" \
              "color8=#4a5c8c" "color9=#ff5c8d" "color10=#33ffdd" "color11=#ffc44d" \
              "color12=#668cff" "color13=#cbb2ed" "color14=#33e1ee" "color15=#ffffff" \
              > ~/.termux/colors.properties
            ;;
          *)
            return
            ;;
        esac
      fi
      ;;

    *"Ubah Jenis Font Terminal"*)
      local font_files=()
      local d f
      for d in "${FONT_DIRS[@]}"; do
        [ -d "$d" ] || continue
        for f in "$d"/*.ttf(N) "$d"/*.otf(N); do
          [ -f "$f" ] && font_files+=("$f")
        done
      done

      mkdir -p ~/.termux
      if [ ${#font_files[@]} -gt 0 ]; then
        local labels=()
        for f in "${font_files[@]}"; do
          labels+=("$(basename "$f") [$f]")
        done
        labels+=("⬅️ Kembali")

        local FONT_PICK
        FONT_PICK=$(printf '%s\n' "${labels[@]}" | "$gum_bin" choose --header="Pilih font lokal")
        [[ -z "$FONT_PICK" || "$FONT_PICK" == *"Kembali"* ]] && return

        local selected_path="${FONT_PICK##*\[}"
        selected_path="${selected_path%\]}"
        cp "$selected_path" ~/.termux/font.ttf
      else
        local FONT_CHOICE
        FONT_CHOICE=$("$gum_bin" choose \
          "💻 JetBrainsMono Nerd Font (Default Cybersmith)" \
          "⚡ FiraCode Nerd Font" \
          "🚀 Hack Nerd Font" \
          "⬅️ Kembali")

        local REPO_RAW="https://raw.githubusercontent.com/ar-abdulazis/thema-termuxx/main"
        case "$FONT_CHOICE" in
          *"JetBrainsMono"*) curl -fsSL "$REPO_RAW/fonts/jetbrains-mono.ttf" -o ~/.termux/font.ttf || return ;;
          *"FiraCode"*)      curl -fsSL "$REPO_RAW/fonts/firacode.ttf" -o ~/.termux/font.ttf || return ;;
          *"Hack"*)          curl -fsSL "$REPO_RAW/fonts/hack.ttf" -o ~/.termux/font.ttf || return ;;
          *)                 return ;;
        esac
      fi
      ;;
    *)
      printf 'Dibatalkan.\n'
      return
      ;;
  esac

  if cybersmith_has_bin "termux-reload-settings"; then
    "$(cybersmith_bin_path termux-reload-settings)"
  fi
  printf '%b\n' "\e[1;32m[✔] Pengaturan berhasil diterapkan! Menyegarkan sesi...\e[0m"
  sleep 0.5
  exec zsh
}

# ==========================================
# 6. BACKUP & RESTORE CONFIG
# ==========================================

unalias backup-termux restore-termux restore-thema reset-termux 2>/dev/null

backup-termux() {
  local BACKUP_DIR="/sdcard/Download/Termux_Backup"
  local ARCHIVE_NAME="cybersmith_config_$(date +%Y%m%d_%H%M%S).tar.gz"

  mkdir -p "$BACKUP_DIR"
  pkg list-installed > ~/.termux/installed_packages.txt 2>/dev/null
  tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" -C ~ .zshrc .termux .hushlogin 2>/dev/null

  printf '%b\n' "\e[1;32m[✔] Backup berhasil disimpan di $BACKUP_DIR/$ARCHIVE_NAME\e[0m"
}

restore-termux() {
  local BACKUP_DIR="/sdcard/Download/Termux_Backup"
  local LATEST_BACKUP
  LATEST_BACKUP=$(ls -t "$BACKUP_DIR"/cybersmith_config_*.tar.gz 2>/dev/null | head -n 1)

  if [ -z "$LATEST_BACKUP" ]; then
    printf '%b\n' "\e[1;31m[✘] File backup tidak ditemukan!\e[0m"
    return 1
  fi

  tar -xzf "$LATEST_BACKUP" -C ~
  if cybersmith_has_bin "termux-reload-settings"; then
    "$(cybersmith_bin_path termux-reload-settings)"
  fi
  exec zsh
}

restore-thema() {
  local BAK_FILE="$HOME/.zshrc.cybersmith.bak"

  if [ ! -f "$BAK_FILE" ]; then
    printf '%b\n' "\e[1;31m[✘] File cadangan (.zshrc.cybersmith.bak) tidak ditemukan!\e[0m"
    return 1
  fi

  printf '%b\n' "\e[1;33m[!] Memulihkan konfigurasi tema Cybersmith dari cadangan lokal...\e[0m"
  mv "$BAK_FILE" "$HOME/.zshrc"
  [ -f "$HOME/.bashrc" ] && sed -i '/alias restore-thema=/d' "$HOME/.bashrc"
  command -v chsh >/dev/null 2>&1 && chsh -s zsh 2>/dev/null || true
  if cybersmith_has_bin "termux-reload-settings"; then
    "$(cybersmith_bin_path termux-reload-settings)"
  fi
  printf '%b\n' "\e[1;32m[✔] Tema Cybersmith berhasil dipulihkan!\e[0m"
  sleep 0.5
  exec zsh
}

reset-termux() {
  local ALIAS_CMD="alias restore-thema='[ -f ~/.zshrc.cybersmith.bak ] && mv ~/.zshrc.cybersmith.bak ~/.zshrc && sed -i \"/alias restore-thema=/d\" ~/.bashrc && chsh -s zsh && exec zsh || echo \"Cadangan tidak ditemukan!\"'"

  printf '%b\n' "\e[1;33m[!] Mengembalikan Termux ke setelan awal (Offline Reset)...\e[0m"
  read "keep_bak?Simpan cadangan ~/.zshrc.cybersmith.bak agar bisa di-restore nanti? (y/n): "

  if [ -f "$HOME/.zshrc" ]; then
    if [[ "$keep_bak" == "y" || "$keep_bak" == "Y" ]]; then
      mv "$HOME/.zshrc" "$HOME/.zshrc.cybersmith.bak"
      touch "$HOME/.bashrc"
      sed -i '/alias restore-thema=/d' "$HOME/.bashrc"
      printf '%s\n' "$ALIAS_CMD" >> "$HOME/.bashrc"
      printf '%b\n' "\e[1;32m[✔] Cadangan disimpan & 'restore-thema' aktif di mode Bash.\e[0m"
    else
      rm -f "$HOME/.zshrc" "$HOME/.zshrc.cybersmith.bak"
      [ -f "$HOME/.bashrc" ] && sed -i '/alias restore-thema=/d' "$HOME/.bashrc"
      printf '%b\n' "\e[1;31m[✔] Konfigurasi dihapus permanen.\e[0m"
    fi
  fi

  rm -f "$HOME/.termux/colors.properties" "$HOME/.termux/font.ttf" "$HOME/.termux/termux.properties" "$HOME/.hushlogin"
  command -v chsh >/dev/null 2>&1 && chsh -s bash 2>/dev/null || true
  if cybersmith_has_bin "termux-reload-settings"; then
    "$(cybersmith_bin_path termux-reload-settings)"
  fi
  exec bash
}
