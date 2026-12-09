# By Abdullah As-Sadeed

# Under Separation

{
  config,
  lib,
  modulesPath,
  options,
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
    ./Modules/Advanced_Configuration_and_Power_Interface.nix
    ./Modules/AppImage.nix
    ./Modules/Archive_Managers.nix
    ./Modules/Avahi.nix
    ./Modules/bat.nix
    ./Modules/BlueZ.nix
    ./Modules/Boot_Graphics_Resource_Table.nix
    ./Modules/brightnessctl.nix
    ./Modules/Catppuccin.nix
    ./Modules/chrony.nix
    ./Modules/Cine.nix
    ./Modules/cliphist.nix
    ./Modules/Cockpit.nix
    ./Modules/Contour.nix
    ./Modules/Coreutils.nix
    ./Modules/CPU-X.nix
    ./Modules/Cursors.nix
    ./Modules/Curtail.nix
    ./Modules/D-Bus.nix
    ./Modules/dconf.nix
    ./Modules/direnv.nix
    ./Modules/Documentation.nix
    ./Modules/Exhibit.nix
    ./Modules/Fastfetch.nix
    ./Modules/Fcitx_5+OpenBangla_Keyboard.nix
    ./Modules/fdroidcl.nix
    ./Modules/FFmpeg.nix
    ./Modules/File_Systems.nix
    ./Modules/Firefox.nix
    ./Modules/Flutter+Android_SDK+Java.nix
    ./Modules/Fonts.nix
    ./Modules/fprintd.nix
    ./Modules/FUSE.nix
    ./Modules/fwupd.nix
    ./Modules/Git.nix
    ./Modules/GitHub.nix
    ./Modules/GNOME_Keyring.nix
    ./Modules/GNU_Bash+Ghost.nix
    ./Modules/GNU_GRand_Unified_Bootloader.nix
    ./Modules/GnuPG.nix
    ./Modules/GPSd.nix
    ./Modules/Graphics.nix
    ./Modules/GTK.nix
    ./Modules/Hardinfo2.nix
    ./Modules/Home_Manager.nix
    ./Modules/hypridle.nix
    ./Modules/Hyprland.nix
    ./Modules/hyprlock.nix
    ./Modules/hyprpaper.nix
    ./Modules/Hyprshot.nix
    ./Modules/i18n.nix
    ./Modules/I2C.nix
    ./Modules/Icecast.nix
    ./Modules/ImHex.nix
    ./Modules/Jellyfin.nix
    ./Modules/KeePassXC.nix
    ./Modules/Kubernetes+etcd+flannel+containerd.nix
    ./Modules/LibreOffice.nix
    ./Modules/libvirt.nix
    ./Modules/Linux.nix
    ./Modules/LocalSend.nix
    ./Modules/logrotate.nix
    ./Modules/Loupe.nix
    ./Modules/Lutris+GameMode.nix
    ./Modules/MariaDB.nix
    ./Modules/Model_Context_Protocol_Servers.nix
    ./Modules/Nautilus+xdg-desktop-portal-gtk+GNOME_Virtual_File_System.nix.nix
    ./Modules/NetworkManager+wpa_supplicant.nix
    ./Modules/nftables.nix
    ./Modules/nix-index.nix
    ./Modules/nix-ld.nix
    ./Modules/Nix+NixOS.nix
    ./Modules/Nocturne.nix
    ./Modules/Non-Volatile_Memory_Express.nix
    ./Modules/nwg-bar.nix
    ./Modules/nwg-drawer.nix
    ./Modules/Ollama.nix
    ./Modules/Open_Broadcaster_Software_Studio.nix
    ./Modules/OpenDM.nix
    ./Modules/OpenSSH.nix
    ./Modules/PAM_Mount.nix
    ./Modules/Papers.nix
    ./Modules/PHP.nix
    ./Modules/PipeWire.nix
    ./Modules/Playerctl.nix
    ./Modules/Plymouth.nix
    ./Modules/Podman+Ghostunnel.nix
    ./Modules/polkit.nix
    ./Modules/PostgreSQL.nix
    ./Modules/Python.nix
    ./Modules/qBittorrent.nix
    ./Modules/Qt.nix
    ./Modules/Resources.nix
    ./Modules/Rofi.nix
    ./Modules/rtl-sdr.nix
    ./Modules/Simple_Desktop_Display_Manager.nix
    ./Modules/Small_Computer_System_Interface.nix
    ./Modules/smartd.nix
    ./Modules/Starship.nix
    ./Modules/Sudo.nix
    ./Modules/SwayNotificationCenter.nix
    ./Modules/sysctl.nix
    ./Modules/SysD_Manager.nix
    ./Modules/Syshud.nix
    ./Modules/systemd-journald+Audit.nix
    ./Modules/systemd-logind.nix
    ./Modules/systemd-resolved.nix
    ./Modules/systemd.nix
    ./Modules/Tailscale.nix
    ./Modules/TLS_Certificate_Files.nix
    ./Modules/Tor.nix
    ./Modules/udev.nix
    ./Modules/udiskie.nix
    ./Modules/UDisks2.nix
    ./Modules/Ungoogled_Chromium.nix
    ./Modules/Universal_Serial_Bus.nix
    ./Modules/Universal_Wayland_Session_Manager.nix
    ./Modules/UPower.nix
    ./Modules/Users.nix
    ./Modules/Ventoy.nix
    ./Modules/Virtual_Console.nix
    ./Modules/vivid.nix
    ./Modules/VSCodium.nix
    ./Modules/Waybar.nix
    ./Modules/Waydroid.nix
    ./Modules/Wayland.nix
    ./Modules/Wayscriber.nix
    ./Modules/WayVNC.nix
    ./Modules/Wireshark.nix
    ./Modules/XDG.nix
    ./Modules/yt-dlp.nix

    ./Hardware_Specific_Modules/ASUS_VivoBook_X415EA.nix
    ./Hardware_Specific_Modules/Fantech_EOS_Lite_GP15L_Multi-Platform_Gamepad.nix
    ./Hardware_Specific_Modules/SDDPNQD-512G-1102.nix
    ./Hardware_Specific_Modules/WDS1TB2G0A-00.nix

    ./User_Preferences.nix
  ];

  boot = {
    hardwareScan = true;

    kernelParams = [
      "boot.shell_on_fail"
      "mitigations=auto"
    ];

    initrd = {
      enable = true;

      kernelModules = config.boot.kernelModules;

      network.enable = false;
    };
  };

  powerManagement.enable = true;

  hardware = {
    enableAllFirmware = config.nixpkgs.config.allowUnfree;
    enableRedistributableFirmware = true;
    firmwareCompression = "zstd";

    block = {
      defaultScheduler = "none";
      defaultSchedulerRotational = "bfq";
      defaultSchedulerExclude = "loop[0-9]*";

      scheduler."mmcblk[0-9]*" = "bfq";
    };
  };

  security = {
    allowSimultaneousMultithreading = true;
    forcePageTableIsolation = true;

    tpm2.enable = true;

    enableWrappers = true;

    pam = {
      services = builtins.listToAttrs (
        map
          (name: {
            inherit name;

            value = {
              unixAuth = true;
              fprintAuth = true;

              rules.auth = {
                unix = {
                  modulePath = "${pkgs.pam}/lib/security/pam_unix.so";
                  control = "sufficient";
                  order = 1;
                };

                fprintd = {
                  modulePath = "${config.services.fprintd.package}/lib/security/pam_fprintd.so";
                  control = "sufficient";
                  order = 2;
                };
              };

              allowNullPassword = pkgs.lib.mkForce false;
              logFailures = true;
              nodelay = false;

              enableGnomeKeyring = config.services.gnome.gnome-keyring.enable;

              gnupg = {
                enable = config.home-manager.users.normal.programs.gpg.enable;
                storeOnly = false;
                noAutostart = false;
              };

              showMotd = true;
            };
          })
          [
            "login"
            "su"
            "vlock"
          ]
      ); # ls /etc/pam.d/
    };
  };

  networking = {
    enableIPv6 = true;

    fqdn = "${config.networking.hostName}.${config.networking.domain}";
  };

  programs = {
    nano.enable = false;

    partition-manager = {
      enable = true;
      package = pkgs.kdePackages.partitionmanager;
    };

    k3b.enable = true;
  };

  environment = {
    systemPackages =
      with pkgs;
      [
        # darling-dmg # BUG: Marked as Broken
        # python314Packages.pymobiledevice3 # BUG: Marked as Broken
        acl
        addlicense
        aegisub
        aide
        aircrack-ng
        angryipscanner
        ansilove
        apkeep
        apkleaks
        ascii-draw
        asciinema
        asciinema-agg
        asciiquarium-transparent
        asnmap
        audio-sharing
        avbroot
        avrdude
        backgroundremover
        bada-bib
        binary
        blanket
        bleachbit
        calligraphy
        cartero
        cavasik
        censor
        certbot-full
        certdump
        clapgrep
        cloc
        cloudflared
        codevis
        colorgrind
        concessio
        constrict
        coulomb
        crlfuzz
        crow-translate
        cve-bin-tool
        cyclonedx-cli
        daemon
        darktable
        dbeaver-bin # To Use the GTK Theme: Window > Preferences > "User Interface" > Appearance > Uncheck "Enable theming"
        ddrescue
        ddrescueview
        delineate
        desktop-file-utils
        dippi
        dmidecode
        dnsrecon
        dot2tex
        dvb-apps
        efibootmgr
        efivar
        egypt
        elf-dissector
        eloquent
        emblem
        esptool
        etherape
        exiftool
        fastlane
        fdt-viewer
        fdupes
        file
        fileinfo
        filen-desktop
        findutils
        flare-floss
        flawz
        freerouting
        fritzing
        gawd
        gawk
        gcc
        gcr_4
        genealogos-cli
        gerbolyze
        gimp-with-plugins
        glab
        glib
        glib-networking
        glibc
        gnome-characters
        gnome-frog
        gnome-multi-writer
        gnucash
        gnugrep
        gnumake
        gnused
        go2tv
        goldendict-ng
        google-lighthouse
        graphviz
        grpc_cli
        gtk-frdp
        gtkhash
        gucharmap
        halftone
        hashes
        heaptrack
        hieroglyphic
        horizon-eda
        hstsparser
        hw-probe
        hyprmag
        imagemagickBig
        inetutils
        inkscape-with-extensions
        inotify-tools
        interception-tools
        iplookup-gtk
        jmol
        jq
        karlender
        kdiff3
        krapslog
        krename
        krita
        krita-plugin-gmic
        kronometer
        labplot
        lenspect
        letterpress
        libimobiledevice
        libnotify
        libsixel
        linux-exploit-suggester
        livecaptions
        logtop
        lorem
        lsb-release
        lsof
        luminance
        lynis
        lyto
        lyx
        macchanger
        mailcap
        metadata-cleaner
        metronome
        mfcuk
        mfoc
        morphosis
        mousam
        mtools
        mtr-gui # mtr --gtk
        nethogs
        newsflash
        normcap
        oha
        openai-whisper
        openssl
        otree
        packet
        paleta
        paper-clip
        parallel-full
        patchelf
        pciutils
        pdfarranger
        pev
        picard
        picard-tools
        play
        poop # POOP = Performance Optimizer Observation Platform
        powershell
        procps
        profile-cleaner
        protocol
        proton-vpn
        psmisc
        qalculate-gtk
        qdirstat
        qr-backup
        qtrvsim
        raider
        rdap
        rp-pppoe
        rpi-imager
        runme
        sbom2dot
        schroedinger
        scorecard
        seer # seergdb
        semver-tool
        share-preview
        sherlock
        sleuthkit
        smag
        songrec
        soundconverter
        spectre-meltdown-checker # sudo spectre-meltdown-checker
        speedtest
        spytrap-adb
        sqlite-analyzer
        sqlite-interactive
        srain
        sslscan
        stellarium
        strace
        strace-analyzer
        subfinder
        switcheroo
        syft
        symlinks
        tauno-monitor
        telegraph
        teleprompter
        terminaltexteffects
        texliveFull
        time
        tpm2-tools
        traitor
        tree
        treegen
        trueseeing
        trufflehog
        tsukae
        turnon
        undollar
        unhide-gui
        universal-android-debloater # uad-ng
        unix-privesc-check
        updog
        upnp-router-control
        upscayl
        util-linux
        valgrind
        valuta
        video2x
        wafw00f
        wayback_machine_downloader
        wayback-machine-archiver
        webfont-bundler
        websocat
        whatfiles
        which
        whois
        wildcard
        woeusb-ng
        wvkbd # wvkbd-mobintl
        xeol
        xoscope
        yaffshiv
        yuview
        zenmap

        (cutter.withPlugins (plugins: [
          plugins.rz-ghidra
        ]))

        (curlFull.override {
          brotliSupport = true;
          c-aresSupport = true;
          gnutlsSupport = false;
          gsaslSupport = true;
          gssSupport = true;
          http2Support = true;
          http3Support = true;
          httpsigSupport = true;
          idnSupport = true;
          ldapSupport = true;
          opensslSupport = true;
          pslSupport = true;
          rustlsSupport = false;
          scpSupport = true;
          websocketSupport = true;
          zlibSupport = true;
          zstdSupport = true;
        })

        (guvcview.override {
          pulseaudioSupport = config.services.pipewire.pulse.enable;
          useGtk = true;
          useQt = false;
        })

        (testdisk-qt.override {
          enableExtFs = true;
          enableNtfs = true;
        }) # qphotorec

        (wget.override {
          withLibpsl = true;
          withOpenssl = true;
        })

        (zint-qt.override {
          withGUI = true;
        })
      ]

      ++ (with pkgs.kdePackages; [
        kalgebra
        kalzium
        kcachegrind
        kcolorchooser
        kdenlive
        kdf
        kmahjongg
        kmouth
        kontrast
        kshisen
        ktimer
        kwave
      ])

      ++ (with pkgs.linphonePackages; [
        bc-decaf
        bc-ispell
        bc-soci
        bc-zxing-cpp
        bctoolbox
        bcunit
        belcard
        belle-sip
        belr
        bzrtp
        liblinphone
        lime
        linphone-desktop
        mediastreamer2
        msopenh264
        ortp
      ])

      ++ (with pkgs.unixtools; [
        arp
        column
        fdisk
        fsck
        getopt
        ifconfig
        net-tools
        ping
        procps
        script
        util-linux
        wall
        watch
        whereis
        write
        xxd
      ])

      ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
        with pkgs;
        [
          megasync # Open Source
        ]
      );

    enableDebugInfo = false;
  };

  users.users.normal.extraGroups = [
    "adm"
    "cdrom"
    "disk"
    "input"
  ];
}
