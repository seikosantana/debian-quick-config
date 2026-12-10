#!/bin/sh
# Downloads quick-config and installs it to /usr/local/bin.
set -eu

# in a function, so a cut-off download cannot run half the script
main() {
    url=https://raw.githubusercontent.com/seikosantana/debian-quick-config/main/quick-config
    command -v apt-get >/dev/null || { echo "quick-config needs a Debian-based system." >&2; exit 1; }
    sudo=
    if [ "$(id -u)" -ne 0 ]; then
        command -v sudo >/dev/null || { echo "sudo is not installed. Run this as root." >&2; exit 1; }
        sudo=sudo
    fi
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    if command -v curl >/dev/null; then curl -fsSL "$url" -o "$tmp"; else wget -qO "$tmp" "$url"; fi
    bash -n "$tmp"
    $sudo install -m 755 "$tmp" /usr/local/bin/quick-config
    echo "Installed. Run: quick-config"
}

main
