<div align="center">

# Bitscoper-WorkStation

My NixOS Configuration

[![No AI](https://raw.githubusercontent.com/nuxy/no-ai-badge/master/badge.svg)](#notes)

</div>

## Details

### Modules (111)

- Advanced Configuration and Power Interface
- AppImage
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
- command-not-found
- Contour
- CPU-X
- Curtail
- D-Bus
- direnv
- Evince
- Exhibit
- Fastfetch
- Fcitx 5
- fdroidcl
- FFmpeg
- Firefox
- Flutter
- Font Manager
- fprintd
- fwupd
- Git
- GNOME Keyring
- GNOME Virtual File System
- GNU Bash
- GNU GRand Unified Bootloader
- GnuPG
- GPSd
- GStreamer
- GTK
- Hardinfo2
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
- Kubernetes
- LibreOffice
- libvirt
- logrotate
- Loupe
- Lutris
- MariaDB
- Nautilus
- NetworkManager
- Nix
- nix-index
- Nocturne
- nwg-bar
- nwg-drawer
- Ollama
- Open Broadcaster Software Studio
- OpenCode
- OpenDM
- OpenSSH
- PeaZip
- PHP
- PipeWire
- Playerctl
- Plymouth
- Podman
- polkit
- PostgreSQL
- qBittorrent
- Qt
- Resources
- Rofi
- rtl-sdr
- Simple Desktop Display Manager
- smartd
- Starship
- Sudo
- SwayNotificationCenter
- sysctl
- SysD Manager
- Syshud
- systemd
- Tailscale
- Tor
- udev
- udiskie
- UDisks2
- Ungoogled Chromium
- Universal Wayland Session Manager
- UPower
- Ventoy
- vivid
- VSCodium
- Waybar
- Waydroid
- Wayscriber
- WayVNC
- Wireshark
- XDG
- xdg-desktop-portal-gtk
- yt-dlp

### Hardware Specific Modules (3)

- ASUS VivoBook X415EA
- Fantech EOS Lite GP15L Multi-Platform Gamepad
- SDDPNQD-512G-1102

### Other Modules (2)

- TLS Certificate Files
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
