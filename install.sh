#!/bin/bash
# Installs (or updates) chats: https://github.com/vgutgutia/chats
#   curl -fsSL https://raw.githubusercontent.com/vgutgutia/chats/main/install.sh | bash
set -euo pipefail

# Set only when this is run as a file (./install.sh), never when piped into bash.
self="${BASH_SOURCE[0]:-}"

main() {
  local url="https://raw.githubusercontent.com/vgutgutia/chats/main/chats"
  local dir="$HOME/.local/bin" here tmp rc
  local bold=$'\033[1m' dim=$'\033[2m' off=$'\033[0m'

  fail() { echo "chats: $*" >&2; exit 1; }

  [ "$(uname)" = "Darwin" ] || fail "this only works on macOS."
  # On a new Mac, python3 is a stub until Apple's command line tools are installed.
  if [ "$(command -v python3 || true)" = "/usr/bin/python3" ] && ! xcode-select -p >/dev/null 2>&1; then
    fail "Python is missing. Run  xcode-select --install  and then try again."
  fi
  python3 -I -c 'import sys, curses, sqlite3; sys.exit(sys.version_info < (3, 9))' 2>/dev/null \
    || fail "Python 3.9 or newer is needed. Run  xcode-select --install  and then try again."

  mkdir -p "$dir"
  tmp=$(mktemp "$dir/.chats.XXXXXX")
  trap "rm -f '$tmp'" EXIT

  # From a clone, use the file next to this script. Otherwise download it.
  here=""
  if [ "$(basename -- "$self")" = "install.sh" ] && [ -f "$self" ]; then
    here=$(cd "$(dirname -- "$self")" && pwd)
  fi
  if [ -n "$here" ] && [ -f "$here/chats" ]; then
    cp "$here/chats" "$tmp"
  else
    curl -fsSL "$url" -o "$tmp" || fail "the download failed. Check your connection and try again."
  fi
  python3 -I -c 'import sys; compile(open(sys.argv[1], encoding="utf-8").read(), "chats", "exec")' "$tmp" \
    || fail "the download looks broken, so nothing was changed."

  # Never overwrite some other program that happens to be called chats.
  if [ -e "$dir/chats" ] && ! grep -q "Home tab for" "$dir/chats"; then
    fail "$dir/chats already exists and isn't this program. Move it away first."
  fi
  chmod 755 "$tmp"
  mv -f "$tmp" "$dir/chats"

  echo
  echo "  ${bold}chats is installed.${off}"
  echo
  case ":$PATH:" in
    *":$dir:"*) ;;
    *)
      case "${SHELL:-}" in */bash) rc="$HOME/.bash_profile" ;; *) rc="$HOME/.zshrc" ;; esac
      if ! grep -qs '# added by chats' "$rc"; then
        printf '\nexport PATH="$HOME/.local/bin:$PATH"  # added by chats\n' >> "$rc"
        echo "  ${dim}Added ~/.local/bin to your PATH in $rc${off}"
      fi
      echo "  Open a new Terminal window, then run:"
      ;;
  esac
  echo "    ${bold}chats${off}         ${dim}your open chats${off}"
  echo "    ${bold}chats --demo${off}  ${dim}try it with made-up chats${off}"
  echo
}

main "$@"
