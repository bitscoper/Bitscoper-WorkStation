# By Abdullah As-Sadeed

# Under Separation

{
  config,
  pkgs,
  ...
}:
let
  designFactor = 8.0;
  transitionDuration = 400; # 400 Milliseconds
in
{
  _class = "nixos";

  _module.args = {
    inherit designFactor transitionDuration;
  };

  imports = [
    ./Modules/Generic_Modules/Advanced_Configuration_and_Power_Interface.nix
    ./Modules/Generic_Modules/AppImage.nix
    ./Modules/Generic_Modules/Archive_Managers.nix
    ./Modules/Generic_Modules/Avahi.nix
    ./Modules/Generic_Modules/bat.nix
    ./Modules/Generic_Modules/BlueZ.nix
    ./Modules/Generic_Modules/Boot_Graphics_Resource_Table.nix
    ./Modules/Generic_Modules/brightnessctl.nix
    ./Modules/Generic_Modules/Catppuccin.nix
    ./Modules/Generic_Modules/Central_Processing_Unit.nix
    ./Modules/Generic_Modules/chrony.nix
    ./Modules/Generic_Modules/Cine.nix
    ./Modules/Generic_Modules/cliphist.nix
    ./Modules/Generic_Modules/Cockpit.nix
    ./Modules/Generic_Modules/Codeberg.nix
    ./Modules/Generic_Modules/Contour.nix
    ./Modules/Generic_Modules/Coreutils.nix
    ./Modules/Generic_Modules/CPU-X.nix
    ./Modules/Generic_Modules/Cursors.nix
    ./Modules/Generic_Modules/Curtail.nix
    ./Modules/Generic_Modules/D-Bus.nix
    ./Modules/Generic_Modules/dconf.nix
    ./Modules/Generic_Modules/direnv.nix
    ./Modules/Generic_Modules/Documentation.nix
    ./Modules/Generic_Modules/Exhibit.nix
    ./Modules/Generic_Modules/eza.nix
    ./Modules/Generic_Modules/Fastfetch.nix
    ./Modules/Generic_Modules/Fcitx_5+OpenBangla_Keyboard.nix
    ./Modules/Generic_Modules/fdroidcl.nix
    ./Modules/Generic_Modules/FFmpeg.nix
    ./Modules/Generic_Modules/File_Systems.nix
    ./Modules/Generic_Modules/Firefox.nix
    ./Modules/Generic_Modules/Firmwares.nix
    ./Modules/Generic_Modules/Flutter+Android_SDK+Java.nix
    ./Modules/Generic_Modules/Fonts.nix
    ./Modules/Generic_Modules/fprintd.nix
    ./Modules/Generic_Modules/FUSE.nix
    ./Modules/Generic_Modules/Git.nix
    ./Modules/Generic_Modules/GitHub.nix
    ./Modules/Generic_Modules/GitLab.nix
    ./Modules/Generic_Modules/GNOME_Keyring.nix
    ./Modules/Generic_Modules/GNU_Bash+Ghost.nix
    ./Modules/Generic_Modules/GNU_GRand_Unified_Bootloader.nix
    ./Modules/Generic_Modules/GNU_nano.nix
    ./Modules/Generic_Modules/GnuPG+PCSC.nix
    ./Modules/Generic_Modules/GPSd.nix
    ./Modules/Generic_Modules/Graphics.nix
    ./Modules/Generic_Modules/GTK.nix
    ./Modules/Generic_Modules/Hardinfo2.nix
    ./Modules/Generic_Modules/Home_Manager.nix
    ./Modules/Generic_Modules/hypridle.nix
    ./Modules/Generic_Modules/Hyprland.nix
    ./Modules/Generic_Modules/hyprlock.nix
    ./Modules/Generic_Modules/hyprpaper.nix
    ./Modules/Generic_Modules/Hyprshot.nix
    ./Modules/Generic_Modules/i18n.nix
    ./Modules/Generic_Modules/I2C.nix
    ./Modules/Generic_Modules/Icecast.nix
    ./Modules/Generic_Modules/iDevice.nix
    ./Modules/Generic_Modules/ImHex.nix
    ./Modules/Generic_Modules/Jellyfin.nix
    ./Modules/Generic_Modules/KeePassXC.nix
    ./Modules/Generic_Modules/Kernel.nix
    ./Modules/Generic_Modules/Kubernetes+etcd+flannel+containerd.nix
    ./Modules/Generic_Modules/LibreOffice.nix
    ./Modules/Generic_Modules/libvirt.nix
    ./Modules/Generic_Modules/LocalSend.nix
    ./Modules/Generic_Modules/logrotate.nix
    ./Modules/Generic_Modules/Loupe.nix
    ./Modules/Generic_Modules/Lutris+GameMode+MangoHud+umu.nix
    ./Modules/Generic_Modules/MariaDB.nix
    ./Modules/Generic_Modules/Model_Context_Protocol_Servers.nix
    ./Modules/Generic_Modules/Nautilus+xdg-desktop-portal-gtk+GNOME_Virtual_File_System.nix.nix
    ./Modules/Generic_Modules/NetworkManager+wpa_supplicant.nix
    ./Modules/Generic_Modules/nftables.nix
    ./Modules/Generic_Modules/nix-index.nix
    ./Modules/Generic_Modules/nix-ld.nix
    ./Modules/Generic_Modules/Nix+NixOS.nix
    ./Modules/Generic_Modules/Nocturne.nix
    ./Modules/Generic_Modules/Non-Volatile_Memory_Express.nix
    ./Modules/Generic_Modules/nwg-bar.nix
    ./Modules/Generic_Modules/nwg-drawer.nix
    ./Modules/Generic_Modules/Ollama.nix
    ./Modules/Generic_Modules/Open_Broadcaster_Software_Studio.nix
    ./Modules/Generic_Modules/OpenDM.nix
    ./Modules/Generic_Modules/OpenSSH.nix
    ./Modules/Generic_Modules/PAM_Mount.nix
    ./Modules/Generic_Modules/Papers.nix
    ./Modules/Generic_Modules/PHP.nix
    ./Modules/Generic_Modules/PipeWire+WirePlumber+Easy_Effects+Real_Time_Audio.nix
    ./Modules/Generic_Modules/Playerctl.nix
    ./Modules/Generic_Modules/Plymouth.nix
    ./Modules/Generic_Modules/Podman+Ghostunnel.nix
    ./Modules/Generic_Modules/polkit.nix
    ./Modules/Generic_Modules/PostgreSQL.nix
    ./Modules/Generic_Modules/Python.nix
    ./Modules/Generic_Modules/qBittorrent.nix
    ./Modules/Generic_Modules/Qt.nix
    ./Modules/Generic_Modules/Resources.nix
    ./Modules/Generic_Modules/Rofi.nix
    ./Modules/Generic_Modules/rtl-sdr.nix
    ./Modules/Generic_Modules/Simple_Desktop_Display_Manager.nix
    ./Modules/Generic_Modules/Small_Computer_System_Interface.nix
    ./Modules/Generic_Modules/smartd.nix
    ./Modules/Generic_Modules/Starship.nix
    ./Modules/Generic_Modules/Sudo.nix
    ./Modules/Generic_Modules/SwayNotificationCenter.nix
    ./Modules/Generic_Modules/sysctl.nix
    ./Modules/Generic_Modules/SysD_Manager.nix
    ./Modules/Generic_Modules/Syshud.nix
    ./Modules/Generic_Modules/systemd-journald+Audit.nix
    ./Modules/Generic_Modules/systemd-logind.nix
    ./Modules/Generic_Modules/systemd-resolved.nix
    ./Modules/Generic_Modules/systemd.nix
    ./Modules/Generic_Modules/Tailscale.nix
    ./Modules/Generic_Modules/TLS_Certificate_Files.nix
    ./Modules/Generic_Modules/Tor.nix
    ./Modules/Generic_Modules/Trusted_Platform_Module.nix
    ./Modules/Generic_Modules/udev.nix
    ./Modules/Generic_Modules/udiskie.nix
    ./Modules/Generic_Modules/UDisks2.nix
    ./Modules/Generic_Modules/Ungoogled_Chromium.nix
    ./Modules/Generic_Modules/Universal_Serial_Bus.nix
    ./Modules/Generic_Modules/Universal_Wayland_Session_Manager.nix
    ./Modules/Generic_Modules/UPower.nix
    ./Modules/Generic_Modules/Users.nix
    ./Modules/Generic_Modules/Ventoy.nix
    ./Modules/Generic_Modules/Virtual_Console.nix
    ./Modules/Generic_Modules/vivid.nix
    ./Modules/Generic_Modules/VSCodium.nix
    ./Modules/Generic_Modules/Waybar.nix
    ./Modules/Generic_Modules/Waydroid.nix
    ./Modules/Generic_Modules/Wayland.nix
    ./Modules/Generic_Modules/Wayscriber.nix
    ./Modules/Generic_Modules/WayVNC.nix
    ./Modules/Generic_Modules/Wireshark.nix
    ./Modules/Generic_Modules/XDG.nix
    ./Modules/Generic_Modules/yt-dlp.nix

    ./Modules/Hardware_Specific_Modules/ASUS_VivoBook_X415EA.nix
    ./Modules/Hardware_Specific_Modules/Fantech_EOS_Lite_GP15L_Multi-Platform_Gamepad.nix
    ./Modules/Hardware_Specific_Modules/SDDPNQD-512G-1102.nix
    ./Modules/Hardware_Specific_Modules/WDS1TB2G0A-00.nix

    ./Modules/Other_Packages.nix

    ./Modules/User_Variables.nix
  ];

  boot.initrd = {
    enable = true;

    kernelModules = config.boot.kernelModules;

    network.enable = false;
  };

  powerManagement.enable = true;

  hardware = {
    block = {
      defaultScheduler = "none";
      defaultSchedulerRotational = "bfq";
      defaultSchedulerExclude = "loop[0-9]*";

      scheduler."mmcblk[0-9]*" = "bfq";
    };
  };

  security.enableWrappers = true;

  networking = {
    enableIPv6 = true;

    fqdn = "${config.networking.hostName}.${config.networking.domain}";
    hostId = builtins.substring 0 8 (builtins.hashString "sha256" config.networking.fqdn);
  };

  programs = {
    partition-manager = {
      enable = true;
      package = pkgs.kdePackages.partitionmanager;
    };

    k3b.enable = true;
  };

  users.users.normal.extraGroups = [
    "adm"
    "cdrom"
    "disk"
    "input"
  ];
}
