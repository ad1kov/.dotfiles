#!/usr/bin/env bash
# Stow dotfiles into $HOME.
#   ./install.sh            ask which set to install
#   ./install.sh cli        CLI packages only (nvim, zsh, tmux, ...)
#   ./install.sh full       CLI + desktop packages, then build dwm
#   ./install.sh dwm        (re)build dwm into ~/.local/bin after editing suckless/dwm/config.h
#   ./install.sh session    add the dwm entry to the login manager (ly), needs sudo
#   ./install.sh uninstall  remove all symlinks (files in the repo are untouched)
# Existing files that would block a link are moved to ~/.dotfiles-backup/<timestamp>/.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME"

command -v stow >/dev/null || { echo "error: GNU stow is not installed" >&2; exit 1; }

# Packages that share a target dir across cli/ and desktop/ must not be folded
# into a single directory symlink, or the second one can't be stowed.
NO_FOLD=(scripts)

packages() { # list package dirs (incl. dot-named ones) in a group
  find "$DOTFILES/$1" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
}

BACKUP="$TARGET/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

backup_conflicts() { # clear whatever blocks stowing: stale links are removed, the rest is moved to $BACKUP
  local conflict path dest
  while read -r conflict; do
    [[ -z $conflict ]] && continue
    path="$TARGET/$conflict"
    if [[ -L $path ]]; then
      dest=$(readlink -f "$path" || true)
      # broken link, or a link left over from an older layout of this repo
      if [[ ! -e $path || $dest == "$DOTFILES"/* ]]; then
        rm "$path"
        echo "    removed stale link ~/$conflict"
        continue
      fi
    fi
    mkdir -p "$BACKUP/$(dirname "$conflict")"
    mv "$path" "$BACKUP/$conflict"
    echo "    backed up ~/$conflict -> $BACKUP/$conflict"
  done < <(stow -n "$@" 2>&1 | sed -n \
    -e 's/.*over existing target \(.*\) since .*/\1/p' \
    -e 's/.*existing target is not owned by stow: \(.*\)$/\1/p')
}

stow_group() { # $1 = group, $2 = stow action flag
  local group=$1 action=$2 pkg flags
  echo "==> $group"
  for pkg in $(packages "$group"); do
    flags=()
    [[ " ${NO_FOLD[*]} " == *" $pkg "* ]] && flags+=(--no-folding)
    [[ $action == -R ]] && backup_conflicts -d "$DOTFILES/$group" -t "$TARGET" "${flags[@]}" "$action" "$pkg"
    stow -d "$DOTFILES/$group" -t "$TARGET" "${flags[@]}" "$action" "$pkg"
    echo "    $pkg"
  done
}

prune_stale() { # drop dangling symlinks into this repo (configs that were removed from it)
  local link
  while read -r link; do
    [[ $(readlink "$link") == *"${DOTFILES##*/}"/* ]] || continue
    rm "$link"
    echo "    removed dangling link ${link/#$TARGET/\~}"
  done < <(find "$TARGET" -maxdepth 1 -xtype l; find "$TARGET/.config" "$TARGET/.local/bin" -maxdepth 3 -xtype l 2>/dev/null)
}

build_dwm() { # dwm lives in suckless/dwm (not stowed), installed to ~/.local/bin, no root needed
  echo "==> dwm"
  make -C "$DOTFILES/suckless/dwm" PREFIX="$TARGET/.local" install clean >/dev/null
  echo "    installed $TARGET/.local/bin/dwm"
}

install_session() { # login manager entry, the only file that lives outside $HOME
  echo "==> session"
  sudo install -Dm644 "$DOTFILES/system/xsessions/dwm.desktop" /usr/share/xsessions/dwm.desktop
  echo "    installed /usr/share/xsessions/dwm.desktop"
}

mode=${1:-}
if [[ -z $mode ]]; then
  echo "What do you want to install?"
  echo "  1) cli   - terminal tools only (servers, WSL, ...)"
  echo "  2) full  - cli + desktop (X11, dwm, launchers, themes)"
  read -rp "Choice [1/2]: " choice
  case $choice in
    1|cli) mode=cli ;;
    2|full) mode=full ;;
    *) echo "aborted"; exit 1 ;;
  esac
fi

case $mode in
  cli)       prune_stale; stow_group cli -R ;;
  full)      prune_stale; stow_group cli -R; stow_group desktop -R; build_dwm ;;
  dwm)       build_dwm ;;
  session)   install_session ;;
  uninstall) stow_group cli -D; [[ -d $DOTFILES/desktop ]] && stow_group desktop -D ;;
  *) echo "usage: $0 [cli|full|dwm|session|uninstall]" >&2; exit 1 ;;
esac

if [[ $mode == full && ! -f /usr/share/xsessions/dwm.desktop ]]; then
  echo "note: run './install.sh session' (sudo) to add dwm to the login screen"
fi

echo "done."
