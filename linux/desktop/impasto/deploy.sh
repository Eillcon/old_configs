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
  backup=$(mktemp -d "$HOME/.impasto-backup.XXXXXXXX")
  printf 'Backup: %s\n' "$backup"
fi
copy_tree "$root/linux/desktop/impasto/config" "$HOME/.config/quickshell"
copy_tree "$root/linux/compositors/hyprland/config" "$HOME/.config/hypr"
copy_tree "$root/linux/desktop/impasto/bin" "$HOME/.local/bin"
copy_tree "$root/linux/desktop/impasto/wallpapers" "$HOME/.local/share/wallpapers"
copy_tree "$root/apps/kitty/config" "$HOME/.config/kitty"
copy_tree "$root/apps/nvim/config" "$HOME/.config/nvim"
printf 'Original package inventory: snapshot/packages/explicit.txt and foreign.txt\n'
printf 'Use a Hyprland session for this baseline. Mango integration is not implemented.\n'
