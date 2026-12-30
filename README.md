<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/branding/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/branding/logo-light.svg">
  <img src="assets/branding/logo-light.svg" alt="V2raySetup" width="420">
</picture>

**Deploy smarter. Configure faster.**

An interactive Bash installer for V2Ray, Xray and sing-box server panels on Linux.<br>
It checks the server, runs the panel's installer, then handles SSL, firewall, Iran IP filtering and tuning.

[![License](https://img.shields.io/github/license/AshkanWatson/V2raySetup?style=flat-square)](LICENSE)
[![Stars](https://img.shields.io/github/stars/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup)
[![Forks](https://img.shields.io/github/forks/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup/forks)
[![Issues](https://img.shields.io/github/issues/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup/issues)
![Bash 4+](https://img.shields.io/badge/Bash-4%2B-4EAA25?style=flat-square&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-555?style=flat-square&logo=linux&logoColor=white)

**English** · [فارسی](README.fa.md)

[Quick Start](#quick-start) · [Panels](#supported-panels) · [Usage](#usage) · [SSL](#ssl-certificates) · [Iran filtering](#iran-ip-filtering) · [Security](#security) · [Troubleshooting](#troubleshooting)

<img src="assets/demo/v2raysetup-demo.gif" alt="V2raySetup in dry-run mode: opening the main menu, browsing the panel list, choosing SSL, Iran filtering and server tuning options, then reviewing the plan" width="800">

<sub>Recorded from the real interface in <code>--dry-run</code> mode. The plan is declined at the end, so nothing is installed. Panels show <code>▲ check</code> because the recording container has no systemd.</sub>

</div>

## Quick Start

Use a fresh server where possible, and open a **root shell** first (`sudo -i`). The one-line command does not work with `sudo` in front of it.

### Recommended

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/AshkanWatson/V2raySetup/main/install.sh)
```

This downloads the `main` branch to `/opt/v2raysetup`, adds the `v2raysetup` command and opens the menu. Run it again to update; it replaces the contents of `/opt/v2raysetup`.

### Inspect first

The script runs as root, so reading it first is a good idea. Clone the repository, review it, and preview a full run without applying anything:

```bash
git clone https://github.com/AshkanWatson/V2raySetup.git
cd V2raySetup
less v2raysetup.sh lib/*.sh
bash v2raysetup.sh install --dry-run
```

The dry run does not need root. When you are ready, run it from the same directory as root:

```bash
bash v2raysetup.sh
```

A clone run this way does not add the `v2raysetup` command. Use `bash v2raysetup.sh` wherever this page says `v2raysetup`.

### Pin a version

There are no tagged releases yet. To stay on code you have reviewed, check out a specific commit in your clone:

```bash
git checkout <commit-sha>
bash v2raysetup.sh
```

This pins V2raySetup only. Panel installers are always downloaded from their own projects at run time.

## Overview

Setting up a proxy panel by hand usually means finding the right installer, checking whether the server can run it, issuing a certificate, opening ports and tuning the kernel, each with its own commands.

V2raySetup puts those steps into one terminal wizard. You choose a panel and answer a few questions, review the plan, and confirm. Nothing is installed or configured before that confirmation.

It is for people who run their own servers: Linux users, system administrators, developers, and anyone hosting for users in Iran.

| | Manual setup | V2raySetup |
|---|---|---|
| Requirements | Read each project's docs | OS, CPU, RAM, disk and ports checked for every panel |
| Panel installer | Find and run it yourself | Downloads the upstream script and gives it your terminal |
| Certificate | Issue, copy, configure | Issued to one fixed path and applied to most panels |
| Firewall and tuning | Separate commands per distro | One checklist, using `ufw`, `firewalld` or `iptables` |
| Preview | None | `--dry-run` prints the steps without applying them |

V2raySetup does not replace the panels or change how they work. You still manage users and inbounds in the panel itself.

## Features

**Interactive terminal interface**
- Arrow-key menus, multi-select lists, input validation and progress display
- Falls back to numbered prompts when there is no interactive terminal

**Panel installation**
- 13 options: 12 panels plus standalone Xray-core
- Live requirement check: `✔ ready`, `▲ check` or `✖ unsupported`
- Detects panels that are already installed

**SSL and certificates**
- Let's Encrypt through acme.sh (HTTP or Cloudflare DNS) or Certbot
- Self-signed certificates for a domain or a bare IP
- Checks that the domain resolves to the server

**Iran-specific traffic management**
- Blocks new outbound connections from the server to Iranian IP ranges
- Optional daily list update, Xray routing rules and a client routing guide

**Firewall and server tuning**
- Configures `ufw`, `firewalld` or `iptables`
- BBR and TCP settings, swap file, open-file limits, fail2ban for SSH

**Automation and diagnostics**
- Dry-run mode, preset answers through environment variables, command log and status page

## Supported Panels

| Panel | ID | Core | Installation | Notes |
|---|---|---|---|---|
| [3x-ui](https://github.com/MHSanaei/3x-ui) | `3x-ui` | Xray | Upstream script | Reality, VLESS, VMess, Trojan, Shadowsocks, Telegram bot |
| [x-ui (alireza0)](https://github.com/alireza0/x-ui) | `x-ui` | Xray | Upstream script | Multi-user x-ui fork |
| [S-UI](https://github.com/alireza0/s-ui) | `s-ui` | sing-box | Upstream script | Hysteria2, TUIC, Reality, ShadowTLS, Naive. Panel on 2095, subscriptions on 2096 |
| [Marzban](https://github.com/Gozargah/Marzban) | `marzban` | Xray | Upstream script, Docker | Multi-node, REST API. SQLite, MySQL or MariaDB |
| [PasarGuard](https://github.com/PasarGuard/panel) | `pasarguard` | Xray | Upstream script, Docker | Marzban successor, multi-node. SQLite, TimescaleDB, PostgreSQL, MySQL or MariaDB |
| [Marzneshin](https://github.com/marzneshin/Marzneshin) | `marzneshin` | Xray, sing-box, Hysteria2 | Upstream script, Docker | Marzban fork with separate nodes. SQLite, MySQL or MariaDB |
| [Hiddify Manager](https://github.com/hiddify/Hiddify-Manager) | `hiddify` | Xray, sing-box | Upstream script | Manages its own SSL and firewall, uses ports 80 and 443 |
| [Remnawave](https://github.com/remnawave/panel) | `remnawave` | Xray | Upstream Compose file, Docker | Multi-node. With a domain and certificate, V2raySetup adds an Nginx HTTPS proxy |
| [H-UI](https://github.com/jonssonyan/h-ui) | `h-ui` | Hysteria2 | Upstream script | UDP-based. Panel on 8081 |
| [Xray-core](https://github.com/XTLS/Xray-core) | `xray-core` | Xray | Official XTLS script | No panel; you edit `config.json` yourself |
| [Npanel](https://github.com/Leiren/Npanel) | `npanel` | Trojan-go, Gost | Upstream script | **Legacy.** Overwrites `/etc/resolv.conf` |
| [x-ui (FranzKafkaYu)](https://github.com/FranzKafkaYu/x-ui) | `x-ui-franz` | Xray | Upstream script | **Legacy.** Upstream repository is archived |
| [x-ui (vaxilu)](https://github.com/vaxilu/x-ui) | `x-ui-vaxilu` | Xray | Upstream script | **Legacy** in this tool: the original x-ui, kept for compatibility |

**Which one should I choose?**

- One server, simplest start: **3x-ui**
- sing-box protocols such as Hysteria2 and TUIC: **S-UI**, or **H-UI** for Hysteria2 only
- Several servers or an API: **PasarGuard** or **Remnawave**
- Many protocols on a fresh Ubuntu server: **Hiddify Manager**

For multi-node panels, V2raySetup installs the main panel only. Add nodes by following the panel's own documentation.

## Requirements

- **Privileges:** root. Only `--help`, `--version` and `--dry-run` work without it.
- **Shell:** Bash 4 or newer. On Alpine, install `bash` and `curl` first.
- **Tools:** `curl` and `tar` for the installer. Other tools, such as `openssl`, `socat`, `ipset` and Docker, are installed when a step needs them.
- **Network:** outbound HTTPS to GitHub, plus Docker Hub for Docker-based panels.
- **Domain:** optional for most panels, needed for Let's Encrypt. Without one, Remnawave is reachable only through an SSH tunnel.
- **systemd:** strongly recommended. Without it, you get a warning and some services may not start.

| Panel | Suggested OS | Architectures | RAM min / recommended | Free disk |
|---|---|---|---|---|
| 3x-ui, x-ui (alireza0) | Ubuntu 20+, Debian 11+, RHEL family 8+, Fedora, Arch, Alpine | amd64, arm64, armv7, armv6, 386, s390x | 256 MB / 1 GB | 1 GB |
| S-UI | Ubuntu 20+, Debian 11+, CentOS 8+, Fedora, Arch | amd64, arm64, armv7, armv6, 386, s390x | 256 MB / 1 GB | 1 GB |
| Marzban, PasarGuard | Ubuntu 20+, Debian 11+, RHEL family 8+ | amd64, arm64 | 1 GB / 2 GB | 5 GB |
| Marzneshin | Ubuntu 20+, Debian 11+ | amd64, arm64 | 1 GB / 2 GB | 5 GB |
| Hiddify Manager | **Ubuntu 22.04 or 24.04 only** | amd64, arm64 | 1 GB / 2 GB | 10 GB |
| Remnawave | Ubuntu 22+, Debian 12+ | amd64, arm64 | 2 GB / 4 GB | 10 GB |
| H-UI | Ubuntu 20+, Debian 11+, CentOS 8+ | amd64, arm64 | 256 MB / 512 MB | 1 GB |
| Xray-core | Any systemd distribution in the catalog | amd64, arm64, armv7, armv6, 386, s390x | 128 MB / 256 MB | 1 GB |
| Npanel | Ubuntu 20, Debian (`apt` only) | amd64 | 256 MB / 512 MB | 1 GB |
| x-ui (FranzKafkaYu, vaxilu) | Ubuntu 16+, Debian 8+, CentOS 7+ | amd64, arm64, s390x | 256 MB / 512 MB | 1 GB |

**What has been tested.** The dry-run test suite passes on Ubuntu 24.04 and Debian 12 containers (amd64). It checks the wizard's logic, not real panel installations. The table reflects the panel catalog in the source, not a tested compatibility matrix. RAM and disk values are practical guidance. OS *versions* are enforced only for Hiddify; for other panels, only the distribution is checked.

## Usage

### The wizard

| Step | What happens |
|---|---|
| 1. Server | Shows OS, CPU, RAM, disk, virtualization, public IP, SSH port, firewall and installed panels |
| 2. Panel | Panel menu with requirement check, plus version, database or channel questions |
| 3. Domain and SSL | Optional domain, DNS check and certificate method |
| 4. Iran bypass | Outbound block, daily update, Xray rules, client guide |
| 5. Firewall and tuning | System update, firewall, BBR, swap, file limits, fail2ban, extra ports |
| 6. Review | Shows the plan and asks for confirmation |

After confirmation, the panel's own installer takes over the terminal and asks its own questions. V2raySetup then continues and saves a summary to `/root/v2raysetup-summary.txt`.

### Commands

| Command | Purpose |
|---|---|
| `v2raysetup` | Interactive menu |
| `v2raysetup install` | Guided setup |
| `v2raysetup panels` | List panels and whether this server can run them |
| `v2raysetup ssl` | Get or renew a certificate |
| `v2raysetup iran` | Iran filtering options |
| `v2raysetup iran-remove` | Remove the Iran block |
| `v2raysetup optimize` | BBR, swap, file limits, fail2ban, system update |
| `v2raysetup firewall` | Open ports |
| `v2raysetup status` | System, certificates, Iran block and listening panel ports |

| Option | Purpose |
|---|---|
| `-n`, `--dry-run` | Print the steps without applying them |
| `-y`, `--yes` | Accept the default for yes/no questions |
| `--panel <id>` | Preselect a panel by ID |
| `--non-interactive` | Use plain prompts and `V2S_ANSWER_*` values instead of menus |
| `--no-color` | Disable colors |
| `-v`, `--version` | Print the version |
| `-h`, `--help` | Print help |

Examples:

```bash
# Can this server run each panel?
v2raysetup panels

# Preview a PasarGuard installation
v2raysetup install --panel pasarguard --dry-run

# Only issue a certificate
v2raysetup ssl
```

A dry run still writes a log, looks up your public IP and downloads the panel installer to a temporary file. It does not run the installer.

### Preset answers

Any V2raySetup question can be answered in advance with `V2S_ANSWER_<KEY>`:

```bash
V2S_ANSWER_PANEL=3x-ui V2S_ANSWER_VERSION= \
V2S_ANSWER_DOMAIN=vpn.example.com V2S_ANSWER_SSL_METHOD=0 V2S_ANSWER_EMAIL= \
V2S_ANSWER_IRAN=1,2 V2S_ANSWER_IRAN_ALLOW= \
V2S_ANSWER_EXTRAS=1,2,3,5 V2S_ANSWER_PORTS="443 8443" \
V2S_ANSWER_GO=y V2S_ANSWER_OPEN_DETECTED=y \
v2raysetup install --non-interactive
```

This is not a fully unattended installation: the panel's own installer may still ask questions. V2raySetup also waits for input if a question has no preset answer, even with `--non-interactive`.

<details>
<summary><b>All answer keys</b></summary>

| Key | Question | Value |
|---|---|---|
| `MENU` | Main menu | 0-based index or label |
| `PANEL` | Panel | Panel ID |
| `FORCE` | Continue when requirements are not met | `y` / `n` |
| `VERSION` | 3x-ui, x-ui or S-UI version | Tag, or empty for latest |
| `DB` | Marzban, Marzneshin or PasarGuard database | Name, such as `sqlite` or `mariadb` |
| `CHANNEL` | Hiddify channel | `release` / `beta` |
| `DOMAIN` | Domain | Domain or empty |
| `SSL_METHOD` | Certificate method with a domain | `0` acme.sh HTTP, `1` acme.sh Cloudflare, `2` Certbot, `3` self-signed, `4` skip |
| `SSL_IP` | HTTPS without a domain | `0` skip, `1` self-signed |
| `SERVER_IP` | Public IPv4 if it cannot be detected | IPv4 |
| `EMAIL` | Let's Encrypt email | Email or empty |
| `CF_TOKEN` | Cloudflare API token | Token |
| `IRAN` | Iran options | `1` block, `2` daily update, `3` Xray rules, `4` client guide; or `none` / `default` |
| `IRAN_ALLOW` | Iranian IPs to keep reachable | IPs or CIDRs, or empty |
| `EXTRAS` | Server preparation in the wizard | `1` update, `2` firewall, `3` BBR, `4` swap, `5` limits, `6` fail2ban; or `none` / `default` |
| `PORTS` | Extra firewall ports | Such as `443 8443`, or empty |
| `GO` | Start the installation | `y` / `n` |
| `OPEN_DETECTED` | Open the ports the panel listens on | `y` / `n` |
| `CONTINUE_AFTER_FAIL` | Continue if the panel installer fails | `y` / `n` |
| `APPLY_SSL` | Apply a new certificate to the installed panel (`ssl` command) | `y` / `n` |

`IRAN` and `EXTRAS` accept comma-separated numbers. The `optimize` command also uses `EXTRAS`, but in a different order: `1` BBR, `2` swap, `3` limits, `4` fail2ban, `5` update.

</details>

### SSL certificates

Certificates are installed to a fixed location:

```text
/root/cert/<domain-or-ip>/fullchain.pem
/root/cert/<domain-or-ip>/privkey.pem
```

| Method | When to use it |
|---|---|
| Let's Encrypt, HTTP (acme.sh) | Default. The domain points to this server and port 80 is reachable |
| Let's Encrypt, Cloudflare DNS (acme.sh) | The domain is proxied by Cloudflare, or port 80 is blocked. Needs an API token with `Zone.DNS:Edit` |
| Let's Encrypt, Certbot | You prefer Certbot. Also needs port 80 |
| Self-signed | No trusted certificate is needed. Browsers show a warning; valid for 10 years |

If Nginx, Apache, Caddy or HAProxy uses port 80, it is stopped briefly during HTTP validation.

How the certificate reaches the panel:

| Panel | Applied automatically | After renewal |
|---|---|---|
| x-ui family | Yes | Files are updated; restart with `systemctl restart x-ui` if the old certificate is still served |
| Marzban, PasarGuard, Marzneshin | Yes, through `UVICORN_SSL_*` in `.env` | Copied and restarted |
| Remnawave | Yes, through Nginx | Nginx is reloaded |
| Hiddify Manager | Not needed | Managed by Hiddify |
| S-UI, H-UI, Xray-core, Npanel | No, enter the paths yourself | Restart the service yourself if needed |

For Remnawave, prefer the **Cloudflare DNS** method. Nginx occupies port 80 after installation, so a later HTTP renewal may fail.

### Iran IP filtering

When users open Iranian websites through a foreign server, those sites see the server's IP and may flag or block it. V2raySetup offers four options:

1. **Block server → Iran.** Uses `ipset` and `iptables` to reject *new* outbound and forwarded connections to Iranian ranges. Users in Iran can still connect to your server.
2. **Daily update.** Refreshes the IP list with a systemd timer, or cron without systemd.
3. **Xray routing rules.** Writes rules for `geoip:ir` and `.ir` domains to `/etc/v2raysetup/xray-iran-routing.json`. You add them to your panel yourself.
4. **Client guide.** Writes `/etc/v2raysetup/client-iran-direct.md`, which explains how to open Iranian sites without the proxy in common clients.

Private ranges are not blocked. If the server's own detected IP is Iranian, the block is not applied.

```bash
v2s-iran-guard status            # current state and number of ranges
v2s-iran-guard check 2.144.0.1   # is this IPv4 address in the list?
v2s-iran-guard refresh           # download the latest list and apply it
v2raysetup iran-remove           # remove the block permanently
```

`v2s-iran-guard remove` clears the current rules only. They return at the next boot or scheduled update, so use `v2raysetup iran-remove` to disable the block.

You can edit these lists in `/etc/v2raysetup/`, then run `v2s-iran-guard refresh`:

| File | Contents |
|---|---|
| `iran-domains.txt` | Domains whose IPs are also blocked |
| `iran-extra.txt` | Extra IPs or CIDRs to block |
| `iran-allow.txt` | Iranian IPs that must stay reachable, such as a relay server. Rewritten each time you set up the block |

## Architecture

```text
V2raySetup/
├── install.sh           # Bootstrap: downloads the app to /opt/v2raysetup
├── v2raysetup.sh        # Entry point: commands, menu, wizard, summary
├── lib/
│   ├── ui.sh            # Terminal interface
│   ├── core.sh          # Command runner, dry run, downloads, validation
│   ├── system.sh        # OS and hardware detection, packages, ports
│   ├── panels.sh        # Panel catalog, requirement checks, installers
│   ├── ssl.sh           # acme.sh, Certbot, self-signed certificates
│   ├── server.sh        # Firewall, BBR, swap, limits, fail2ban
│   ├── iran.sh          # Iran filtering setup, Xray rules, client guide
│   └── iran-guard.sh    # Installed as /usr/local/sbin/v2s-iran-guard
├── tests/
│   ├── run.sh           # Dry-run test suite
│   └── pty_drive.py     # Drives the interactive UI in tests
├── assets/              # Logo, icon and terminal demo
├── installapt.sh        # Legacy v1 script (also InstallApt.sh)
└── installyum.sh        # Legacy v1 script (also InstallYum.sh)
```

```mermaid
flowchart TD
    A[Server check] --> B[Panel, SSL, Iran and tuning questions]
    B --> C{Confirm plan?}
    C -- No --> X[Exit, nothing installed]
    C -- Yes --> D[Base tools, updates, tuning, firewall]
    D --> E[Issue certificate]
    E --> F[Run the panel installer]
    F --> G[Apply certificate to panel]
    G --> H[Apply Iran filtering]
    H --> I[Offer to open detected panel ports]
    I --> J[Summary]
```

The certificate is issued before the panel is installed, while port 80 is more likely to be free.

The v1 scripts `installapt.sh` and `installyum.sh` are kept for reference and are superseded by `v2raysetup`. Avoid `installapt.sh` over SSH: it enables `ufw` before allowing port 22.

## Security

V2raySetup runs as root and executes third-party code. It has not been independently audited. Review the code and use `--dry-run` before running it on a server you care about.

### What it can change

| Area | Changes |
|---|---|
| Files | `/opt/v2raysetup`, `/usr/local/bin/v2raysetup`, `/etc/v2raysetup/`, `/root/cert/`, `/var/log/v2raysetup.log`, `/root/v2raysetup-summary.txt` |
| Packages | Installs missing tools; upgrades system packages if selected |
| Kernel and limits | `99-v2raysetup.conf` in `/etc/sysctl.d/`, `/etc/security/limits.d/` and `/etc/systemd/system.conf.d/` |
| Swap | `/swapfile` and an `/etc/fstab` entry |
| Services | `v2s-iran-guard` and `v2s-iran-update` systemd units or cron entries, fail2ban jail, Nginx site for Remnawave |

Tuning, swap, firewall and fail2ban changes are applied only if selected. Panel installers make additional changes of their own.

### Firewall behavior

The detected SSH port is always allowed first. Each selected port is opened for both TCP and UDP.

| Backend | Behavior |
|---|---|
| `ufw` | Denies other incoming traffic, allows outgoing traffic, enables the firewall |
| `firewalld` | Enables the service and adds permanent port rules |
| `iptables` | Adds allow rules only. It does **not** deny other traffic, and the rules are not saved across reboots |

Ports published by Docker can bypass `ufw` rules. Keep a second SSH session or your provider's console open while changing the firewall.

### Third-party code

Panel installers, [acme.sh](https://github.com/acmesh-official/acme.sh) and Docker's install script are downloaded over HTTPS from their projects and run as root. V2raySetup does not pin their versions or verify checksums.

### Protect your secrets

- **The Cloudflare API token is written to `/var/log/v2raysetup.log` in plain text**, and acme.sh stores it for renewals. Limit the token to one zone, restrict the log with `chmod 600 /var/log/v2raysetup.log`, and remove the token from it afterwards.
- Change any default panel credentials right after installation.
- Remove tokens, domains and IP addresses before sharing logs.

### Reporting a vulnerability

Please do not publish exploit details in a public issue. [Open an issue](https://github.com/AshkanWatson/V2raySetup/issues/new) asking for a private contact channel, without including the details.

## Troubleshooting

Start with the status page and the log:

```bash
v2raysetup status
tail -n 50 /var/log/v2raysetup.log
```

The log covers V2raySetup's own commands. Output from interactive panel installers appears only in your terminal.

| Problem | What to do |
|---|---|
| **Panel installer could not be downloaded** | Check that the server can reach `raw.githubusercontent.com`. If the URL shown returns 404, upstream has moved its installer: please open an issue |
| **"Failed to fetch x-ui version"** | Usually a GitHub API limit. V2raySetup tries to find the latest version another way; you can also enter a version tag yourself |
| **Let's Encrypt HTTP validation fails** | Point the domain to this server, turn off the Cloudflare proxy and open port 80 at your provider, or use the Cloudflare DNS method. Then run `v2raysetup ssl` |
| **Docker "429 Too Many Requests"** | Docker Hub limits shared IPs. Remnawave pulls are retried automatically; for other panels, wait a few minutes and run the setup again |
| **Marzban, PasarGuard or Marzneshin stays on live logs** | Press **Ctrl+C** once. V2raySetup continues with the remaining steps |
| **Panel is unreachable** | Check its port with `v2raysetup status`, open it with `v2raysetup firewall`, and check your provider's firewall |
| **The server must reach an Iranian IP** | Add it to `/etc/v2raysetup/iran-allow.txt` and run `v2s-iran-guard refresh` |
| **BBR or swap was skipped** | Neither can be changed in OpenVZ or LXC containers. BBR also needs kernel 4.9 or newer |

### Removing V2raySetup

There is no uninstall command. This removes the Iran block and the tool itself:

```bash
v2raysetup iran-remove
rm -rf /opt/v2raysetup
rm -f /usr/local/bin/v2raysetup /usr/local/sbin/v2s-iran-guard
```

Panels, certificates, firewall rules and tuning files stay in place. Remove panels with their own tools.

## Contributing

Bug reports, feature requests, documentation fixes and pull requests are welcome, in English or Persian. Reports from real installations are especially useful, because the test suite only covers dry runs.

- **Bugs and ideas:** [open an issue](https://github.com/AshkanWatson/V2raySetup/issues). For bugs, include your distribution and version, architecture, panel, V2raySetup version and the relevant log lines, with secrets removed.
- **Code:** keep changes focused and run the tests before opening a pull request.
- **New panels:** add the metadata and installer URL in `lib/panels.sh`. The test suite then covers the new ID automatically.

The tests make no system changes. Run them as root in a container or VM:

```bash
chmod +x v2raysetup.sh
bash tests/run.sh
bash tests/run.sh --pty   # also tests the interactive UI, needs python3
```

ShellCheck runs as part of the suite if it is installed.

## License and Credits

Released under the [MIT License](LICENSE). Created by [AshkanWatson](https://github.com/AshkanWatson).

V2raySetup builds on the work of:

- The panel and core projects listed in [Supported Panels](#supported-panels), each under its own license
- [Chocolate4U/Iran-v2ray-rules](https://github.com/Chocolate4U/Iran-v2ray-rules) and [ipverse](https://github.com/ipverse/rir-ip) for Iranian IP ranges
- [acme.sh](https://github.com/acmesh-official/acme.sh) and [Certbot](https://certbot.eff.org/) for certificates
- [Geist](https://github.com/vercel/geist-font) (SIL Open Font License) for the logo lettering
- Claude Code and OpenCode, which inspired the terminal interface

Please follow the laws that apply to you and your server.

## Support the Project

If V2raySetup saved you some time, a star helps others find it. Feedback on what worked, and what didn't, is just as valuable.
