<div align="center">

# Bitscoper-WorkStation

My NixOS Configuration

[![No AI](https://raw.githubusercontent.com/nuxy/no-ai-badge/master/badge.svg)](#notes)

</div>

## Details

### Modules (131)

- Advanced Configuration and Power Interface
- AppImage
- Archive Managers
- Avahi
- bat
- BlueZ
- Boot Graphics Resource Table
- brightnessctl
- Btrfs
- Catppuccin
- chrony
- Cine
- cliphist
- Cockpit
- Contour
- Coreutils
- CPU-X
- Cursors
- Curtail
- D-Bus
- dconf
- direnv
- Documentation
- Exhibit
- Fastfetch
- Fcitx 5, OpenBangla Keyboard
- fdroidcl
- FFmpeg
- Firefox
- Flutter, Android SDK, Java
- Fonts
- fprintd
- FUSE
- fwupd
- Git
- GitHub
- GNOME Keyring
- GNU Bash, Ghost
- GNU GRand Unified Bootloader
- GnuPG
- GPSd
- Graphics
- GTK
- Hardinfo2
- Home Manager
- hypridle
- Hyprland
- hyprlock
- hyprpaper
- Hyprshot
- i18n
- I2C
- Icecast
- ImHex
- Jellyfin
- KeePassXC
- Kubernetes, etcd, flannel, containerd
- LibreOffice
- libvirt
- Linux
- LocalSend
- logrotate
- Loupe
- Lutris, GameMode
- MariaDB
- Model Context Protocol Servers
- Nautilus, xdg-desktop-portal-gtk, GNOME Virtual File System
- NetworkManager, wpa_supplicant
- nftables
- nix-index
- nix-ld
- Nix, NixOS
- Nocturne
- Non-Volatile Memory Express
- nwg-bar
- nwg-drawer
- Ollama
- Open Broadcaster Software Studio
- OpenDM
- OpenSSH
- PAM Mount
- Papers
- PHP
- PipeWire
- Playerctl
- Plymouth
- Podman, Ghostunnel
- polkit
- PostgreSQL
- Python
- qBittorrent
- Qt
- Resources
- Rofi
- rtl-sdr
- Simple Desktop Display Manager
- Small Computer System Interface
- smartd
- Starship
- Sudo
- SwayNotificationCenter
- sysctl
- SysD Manager
- Syshud
- systemd
- systemd-journald
- systemd-logind
- systemd-revolved, Audit
- Tailscale
- TLS Certificate Files
- Tor
- udev
- udiskie
- UDisks2
- Ungoogled Chromium
- Universal Serial Bus
- Universal Wayland Session Manager
- UPower
- Users
- Ventoy
- Virtual Console
- vivid
- VSCodium
- Waybar
- Waydroid
- Wayland
- Wayscriber
- WayVNC
- Wireshark
- XDG
- yt-dlp

### Hardware Specific Modules (4)

- ASUS VivoBook X415EA
- Fantech EOS Lite GP15L Multi-Platform Gamepad
- SDDPNQD-512G-1102
- WDS1TB2G0A-00

### Other Module (1)

- User Preferences

## Run

```sh
sudo nix-channel --list

sudo nix-channel --remove nixos

sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos

sudo nix-channel --list

sudo nix-channel --update && sudo nix-env -u --always

nix-shell -p gitFull --run 'sudo nixos-rebuild boot --install-bootloader --option experimental-features "nix-command flakes" --refresh --upgrade-all --max-jobs=1'
```

## Notes

- I only use AI to search for alternatives and possibilities during brainstorming. AI-generated code from contributors is also not allowed.
- I commit multiple changes in a single commit.
- I write commit messages in Title Case and past tense, leaving out articles to keep them concise while still showing details.
- I previously reuploaded the repository to clean up the commit history and later deleted some commits.
- I later [PGP](https://github.com/bitscoper/bitscoper#pgp-public-key)-signed all my commits, so they show later dates.
