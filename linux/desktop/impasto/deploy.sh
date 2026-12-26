#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")/../../.."
root=$PWD
backup=""
copy_tree() {
  local src=$1 dest=$2
  printf '%s -> %s\n' "$src" "$dest"
  if [[ ${1:-} && $mode == --apply ]]; then
    if [[ -e $dest || -L $dest ]]; then
      mkdir -p "$backup/$(dirname "${dest#"$HOME"/}")"
      cp -a -- "$dest" "$backup/${dest#"$HOME"/}"
    fi
    mkdir -p -- "$dest"
    cp -a -- "$src/." "$dest/"
  fi
}
mode=${1:---plan}
case "$mode" in --plan|--apply) ;; *) exit 2;; esac
if [[ $mode == --apply ]]; then
  [[ $EUID != 0 ]] || exit 1
  sudo pacman -Syu --needed \
    hyprland quickshell kitty neovim awww pipewire pipewire-pulse wireplumber \
    networkmanager bluez bluez-utils upower brightnessctl playerctl wl-clipboard \
    grim hyprpicker hyprsunset hyprshutdown python qt6-multimedia qt6-imageformats \
    ttf-jetbrains-mono-nerd inter-font noto-fonts noto-fonts-emoji \
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-terminal-exec \
    polkit-kde-agent power-profiles-daemon accountsservice cava ffmpeg \
    imagemagick satty tesseract tesseract-data-eng python-recurring-ical-events \
    khal yazi zsh starship zoxide fzf ripgrep fd qt6ct
  backup=$(mktemp -d "$HOME/.impasto-backup.XXXXXXXX")
  printf 'Backup: %s\n' "$backup"
fi
copy_tree "$root/linux/desktop/impasto/config" "$HOME/.config/quickshell"
copy_tree "$root/linux/compositors/hyprland/config" "$HOME/.config/hypr"
copy_tree "$root/linux/desktop/impasto/bin" "$HOME/.local/bin"
copy_tree "$root/linux/desktop/impasto/wallpapers" "$HOME/.local/share/wallpapers"
copy_tree "$root/snapshot/home/.local/state/quickshell" "${XDG_STATE_HOME:-$HOME/.local/state}/quickshell"
if [[ $mode == --apply ]]; then
  python - "${XDG_STATE_HOME:-$HOME/.local/state}/quickshell/state.json" "$HOME" <<'PY'
import json, sys
from pathlib import Path
p = Path(sys.argv[1])
data = json.loads(p.read_text())
wallpaper = data.get("currentWallpaper", "")
if wallpaper:
    data["currentWallpaper"] = str(Path(sys.argv[2]) / ".local/share/wallpapers" / Path(wallpaper).name)
p.write_text(json.dumps(data, indent=2) + "\n")
PY
fi
copy_tree "$root/apps/kitty/config" "$HOME/.config/kitty"
copy_tree "$root/apps/nvim/config" "$HOME/.config/nvim"
printf 'Original package inventory: snapshot/packages/explicit.txt and foreign.txt\n'
printf 'Use a Hyprland session for this baseline. Mango integration is not implemented.\n'
