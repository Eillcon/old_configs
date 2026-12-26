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
    khal yazi zsh starship zoxide fzf ripgrep fd qt6ct btop fastfetch imv
  # Stop the old shell before replacing its watched state files.
  if pgrep -u "$UID" -x quickshell >/dev/null; then
    pkill -TERM -u "$UID" -x quickshell || true
    for ((i=0;i<50;i++)); do
      pgrep -u "$UID" -x quickshell >/dev/null || break
      sleep 0.1
    done
    if pgrep -u "$UID" -x quickshell >/dev/null; then
      echo 'Quickshell is still running; refusing to overwrite live settings.' >&2
      exit 1
    fi
  fi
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
profiles = json.loads((p.parent / "profiles.json").read_text())
profile = next(x for x in profiles["profiles"] if x["id"] == "mxqm771zgb3n")
settings_path = p.parent / "settings.json"
settings = json.loads(settings_path.read_text())
settings.update(profile["settings"])
settings_path.write_text(json.dumps(settings, indent=2) + "\n")
profiles["active"] = profile["id"]
(p.parent / "profiles.json").write_text(json.dumps(profiles, indent=2) + "\n")
data["activeTheme"] = profile["palette"]
data["currentWallpaper"] = profile["wallpaper"]
data["currentMotion"] = ""
wallpaper = data.get("currentWallpaper", "")
if wallpaper:
    data["currentWallpaper"] = str(Path(sys.argv[2]) / ".local/share/wallpapers" / Path(wallpaper).name)
p.write_text(json.dumps(data, indent=2) + "\n")
PY
fi
copy_tree "$root/apps/kitty/config" "$HOME/.config/kitty"
copy_tree "$root/apps/nvim/config" "$HOME/.config/nvim"
for name in btop cava fastfetch gtk-3.0 gtk-4.0 imv qt6ct yazi zsh; do
  copy_tree "$root/snapshot/home/.config/$name" "$HOME/.config/$name"
done
printf '%s -> %s\n' "$root/snapshot/home/.zshrc" "$HOME/.zshrc"
if [[ $mode == --apply ]]; then
  if [[ -e $HOME/.zshrc ]]; then cp -a "$HOME/.zshrc" "$backup/.zshrc"; fi
  cp -a "$root/snapshot/home/.zshrc" "$HOME/.zshrc"
  # Verify the copied files before starting the shell again.
  for name in quickshell hypr kitty nvim btop cava fastfetch gtk-3.0 gtk-4.0 imv qt6ct yazi zsh; do
    diff -qr "$root/snapshot/home/.config/$name" "$HOME/.config/$name"
  done
  python - "${XDG_STATE_HOME:-$HOME/.local/state}/quickshell" <<'PY'
import json, sys
from pathlib import Path
p = Path(sys.argv[1])
profiles = json.loads((p / "profiles.json").read_text())
profile = next(x for x in profiles["profiles"] if x["id"] == profiles["active"])
settings = json.loads((p / "settings.json").read_text())
state = json.loads((p / "state.json").read_text())
assert profile["id"] == "mxqm771zgb3n"
assert all(settings[k] == v for k, v in profile["settings"].items())
assert state["activeTheme"] == profile["palette"]
assert Path(state["currentWallpaper"]).is_file()
assert settings["dockEnabled"] is False
PY
  cmp "$root/snapshot/home/.zshrc" "$HOME/.zshrc"
  printf 'Configuration verification passed. Start a fresh Hyprland session.\n'
fi
printf 'Original package inventory: snapshot/packages/explicit.txt and foreign.txt\n'
printf 'Use a Hyprland session for this baseline. Mango integration is not implemented.\n'
