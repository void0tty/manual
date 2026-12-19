#!/bin/sh
# manual installer — macOS, Linux (Ubuntu, Debian, Kali, Fedora, Arch…), WSL, BSD
#   curl -fsSL https://raw.githubusercontent.com/void0tty/manual/main/install.sh | sh
# uninstall:  rm ~/.local/bin/manual && rm -rf ~/.local/share/manual ~/.cache/manual
set -eu

REPO=${MANUAL_REPO:-void0tty/manual}
BIN=${MANUAL_BIN:-$HOME/.local/bin}
URL=${MANUAL_URL:-https://raw.githubusercontent.com/$REPO/main/manual}

say()  { printf '  %s\n' "$*"; }
short() { case $1 in "$HOME"/*) printf '~/%s' "${1#"$HOME"/}" ;; *) printf '%s' "$1" ;; esac; }   # /Users/x/.zshrc → ~/.zshrc
fail() { printf '  manual: %s\n' "$*" >&2; exit 1; }

missing=""
for c in bash curl unzip gzip awk tar; do command -v "$c" >/dev/null 2>&1 || missing="$missing $c"; done
if [ -n "$missing" ]; then
  hint="install:$missing"
  command -v apt-get >/dev/null 2>&1 && hint="sudo apt-get install -y$missing"
  command -v dnf     >/dev/null 2>&1 && hint="sudo dnf install -y$missing"
  command -v pacman  >/dev/null 2>&1 && hint="sudo pacman -S --needed$missing"
  command -v apk     >/dev/null 2>&1 && hint="sudo apk add$missing"
  command -v brew    >/dev/null 2>&1 && hint="brew install$missing"
  fail "needs$missing first →  $hint"
fi
command -v man >/dev/null 2>&1 || say "tip: install 'man' too, so 'explain' can read every option"

mkdir -p "$BIN"
say "downloading manual → $(short "$BIN")/manual"
curl -fsSL "$URL" -o "$BIN/manual.tmp" || fail "download failed"
head -1 "$BIN/manual.tmp" | grep -q bash || { rm -f "$BIN/manual.tmp"; fail "download was not the script"; }
mv "$BIN/manual.tmp" "$BIN/manual" && chmod +x "$BIN/manual"

# put ~/.local/bin on PATH for the user's shell, once
case ":$PATH:" in
  *":$BIN:"*) ;;
  *)
    case ${SHELL:-} in
      */zsh)  rc=$HOME/.zshrc ;;
      */fish) rc="" ; mkdir -p "$HOME/.config/fish/conf.d"
              echo "fish_add_path $BIN" > "$HOME/.config/fish/conf.d/manual.fish" ;;
      *)      rc=$HOME/.bashrc ;;
    esac
    if [ -n "${rc:-}" ] && ! grep -qs "$BIN" "$rc"; then
      printf '\n# manual\nexport PATH="%s:$PATH"\n' "$BIN" >> "$rc"
      say "added $(short "$BIN") to PATH in $(short "$rc")"
    fi
    export PATH="$BIN:$PATH"
    newshell=1 ;;
esac

"$BIN/manual" update || fail "could not download the pages"

printf '\n'
say "done. type:  manual"
[ -n "${newshell:-}" ] && say "(open a new terminal first, so your shell sees it)"
printf '\n'
