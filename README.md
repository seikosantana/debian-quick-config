# debian-quick-config

An interactive menu for setting up a fresh Debian-based machine.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/seikosantana/debian-quick-config/main/install.sh | sh
```

Without curl:

```sh
wget -qO- https://raw.githubusercontent.com/seikosantana/debian-quick-config/main/install.sh | sh
```

Then run:

```sh
quick-config
```

Run it as your normal user. It restarts itself under `sudo` and configures your account.
If you run it as root, it asks which user to configure.

## What it does

| Menu | Options |
|---|---|
| status | Summary of the current setup |
| sudo | Passwordless sudo on or off |
| system | Hostname, timezone, locale, apt update, upgrade and autoremove |
| packages | Common tools, including git, htop, btop, tmux and build-essential |
| ssh | Authorized keys, password login, root login, port |
| firewall | ufw on or off, allow and remove ports |
| wireguard | Add or edit a WireGuard tunnel in an editor (paste the config), optionally started at boot |
| updates | Unattended security upgrades |
| swap | Create, resize or remove a swapfile |
| docker | Docker Engine and Compose from Docker's repository, docker group |
| github | git, GitHub CLI, git identity, GitHub login, agent co-author lines |
| agents | Claude Code, Codex, OpenCode, Herdr, and a status line for Claude Code and Codex |
| plugins | Ponytail, context-mode, and one Playwright MCP server shared by the agents |
| apps | FreeCAD, SolidCraft and the ArtCraft suite, by profile (office, CAD, creative, multimedia, 3D) or one by one |

## Security notes

- Some menus download and run installers from third parties (NodeSource, Anthropic,
  OpenAI, OpenCode, Herdr) and install their plugins. Use them only if you trust those sources.
- Passwordless sudo and the `docker` group give your user, and any agent running as
  your user, full root access.
- The shared Playwright server listens on `127.0.0.1:8931` with no password, so any
  local user can use it. Its browser runs without Chromium's sandbox.

## Testing status

Tried on Ubuntu 26.04 only. Package, Docker, GitHub CLI, agent and plugin installs have
run on a real machine. Several settings (hostname, timezone, locale, firewall, SSH
restart, swap activation, unattended upgrades) have not been run for real, and plain
Debian is untested. Keep your current session open when changing SSH or firewall settings.
