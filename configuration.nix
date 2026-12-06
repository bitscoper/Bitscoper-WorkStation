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
    ./Modules/Avahi.nix
    ./Modules/bat.nix
    ./Modules/Block_IO_Scheduler.nix
    ./Modules/BlueZ.nix
    ./Modules/Boot_Graphics_Resource_Table.nix
    ./Modules/brightnessctl.nix
    ./Modules/Btrfs.nix
    ./Modules/Catppuccin.nix
    ./Modules/chrony.nix
    ./Modules/Cine.nix
    ./Modules/cliphist.nix
    ./Modules/Cockpit.nix
    ./Modules/Contour.nix
    ./Modules/CPU-X.nix
    ./Modules/Cursors.nix
    ./Modules/Curtail.nix
    ./Modules/D-Bus.nix
    ./Modules/dconf.nix
    ./Modules/direnv.nix
    ./Modules/Documentation.nix
    ./Modules/Evince.nix
    ./Modules/Exhibit.nix
    ./Modules/Fastfetch.nix
    ./Modules/Fcitx_5+OpenBangla_Keyboard.nix
    ./Modules/fdroidcl.nix
    ./Modules/FFmpeg.nix
    ./Modules/Firefox.nix
    ./Modules/Flutter+Android_SDK+Java.nix
    ./Modules/Fonts.nix
    ./Modules/fprintd.nix
    ./Modules/fwupd.nix
    ./Modules/Git.nix
    ./Modules/GitHub.nix
    ./Modules/GNOME_Keyring.nix
    ./Modules/GNU_Bash+Ghost.nix
    ./Modules/GNU_GRand_Unified_Bootloader.nix
    ./Modules/GnuPG.nix
    ./Modules/GPSd.nix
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
    ./Modules/Nix.nix
    ./Modules/Nocturne.nix
    ./Modules/Non-Volatile_Memory_Express.nix
    ./Modules/nwg-bar.nix
    ./Modules/nwg-drawer.nix
    ./Modules/Ollama.nix
    ./Modules/Open_Broadcaster_Software_Studio.nix
    ./Modules/OpenDM.nix
    ./Modules/OpenSSH.nix
    ./Modules/PAM_Mount.nix
    ./Modules/PeaZip.nix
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
    ./Modules/systemd-journald.nix
    ./Modules/systemd-logind.nix
    ./Modules/systemd-resolved.nix
    ./Modules/systemd.nix
    ./Modules/Tailscale.nix
    ./Modules/Tor.nix
    ./Modules/udev.nix
    ./Modules/udiskie.nix
    ./Modules/UDisks2.nix
    ./Modules/Ungoogled_Chromium.nix
    ./Modules/Universal_Serial_Bus.nix
    ./Modules/Universal_Wayland_Session_Manager.nix
    ./Modules/UPower.nix
    ./Modules/Ventoy.nix
    ./Modules/Virtual_Console.nix
    ./Modules/vivid.nix
    ./Modules/VSCodium.nix
    ./Modules/Waybar.nix
    ./Modules/Waydroid.nix
    ./Modules/Wayscriber.nix
    ./Modules/WayVNC.nix
    ./Modules/Wireshark.nix
    ./Modules/XDG.nix
    ./Modules/yt-dlp.nix

    ./TLS_Certificate_Files.nix

    ./Hardware_Specific_Modules/ASUS_VivoBook_X415EA.nix
    ./Hardware_Specific_Modules/Fantech_EOS_Lite_GP15L_Multi-Platform_Gamepad.nix
    ./Hardware_Specific_Modules/SDDPNQD-512G-1102.nix

    ./User_Preferences.nix
  ];

  nixpkgs.overlays = [
    (final: previous: {
      coreutils-full = previous.coreutils-full.override {
        aclSupport = true;
        withOpenssl = true;
      };
    })
  ];

  appstream.enable = true;

  system = {
    copySystemConfiguration = true;

    switch.enable = true;
    tools = {
      nixos-build-vms.enable = true;
      nixos-enter.enable = true;
      nixos-generate-config.enable = true;
      nixos-install.enable = true;
      nixos-option.enable = true;
      nixos-rebuild.enable = true;
      nixos-version.enable = true;
    };

    stateVersion = "27.05"; # First: 24.05
  };

  boot = {
    extraModulePackages = with config.boot.kernelPackages; [
      # openafs # FIXME: Build Failure
      # zfs_unstable # BUG: Marked as Broken
      apfs
      bcachefs
    ];

    hardwareScan = true;

    kernelParams = [
      "boot.shell_on_fail"
      "mitigations=auto"
    ];

    initrd = {
      enable = true;

      kernelModules = config.boot.kernelModules;

      network.enable = true;
    };

    tmp.cleanOnBoot = true;
  };

  powerManagement.enable = true;

  hardware = {
    enableAllFirmware = config.nixpkgs.config.allowUnfree;
    enableRedistributableFirmware = true;
    firmwareCompression = "zstd";

    graphics = {
      enable = true;
      enable32Bit = true;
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

    domain = "local";
    hostName = "bitscoper-workstation";
    fqdn = "${config.networking.hostName}.${config.networking.domain}";
  };

  services.accounts-daemon.enable = true;

  programs = {
    nano.enable = false;

    partition-manager = {
      enable = true;
      package = pkgs.kdePackages.partitionmanager;
    };

    k3b.enable = true;
  };

  environment = {
    enableAllTerminfo = true;

    homeBinInPath = true;
    localBinInPath = true;

    systemPackages =
      with pkgs;
      [
        # darling-dmg # BUG: Marked as Broken
        # python314Packages.pymobiledevice3 # BUG: Marked as Broken
        # reiser4progs # BUG: Marked as Broken
        acl
        addlicense
        aegisub
        aide
        aircrack-ng
        android-backup-extractor
        angryipscanner
        ansilove
        apfs-fuse
        apfsprogs
        apkeep
        apkleaks
        archivemount
        arduino-cli
        arduino-core
        arduino-ide
        arduino-ota
        arj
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
        bcachefs-tools
        binary
        bindfs
        blanket
        bleachbit
        btfs
        bzip3
        calligraphy
        cartero
        cavasik
        celt
        censor
        certbot-full
        certdump
        chunkfs
        clapgrep
        clinfo
        cloc
        cloneit
        cloudflared
        codevis
        colorgrind
        compsize
        concessio
        constrict
        coreutils-full
        coulomb
        cpio
        cramfsprogs
        crlfuzz
        crow-translate
        cryptsetup
        cve-bin-tool
        cyclonedx-cli
        daemon
        darktable
        davfs2
        dbeaver-bin # To Use the GTK Theme: Window > Preferences > "User Interface" > Appearance > Uncheck "Enable theming"
        ddrescue
        ddrescueview
        dduper
        delineate
        desktop-file-utils
        dig
        dippi
        dislocker
        disorderfs
        dmg2img
        dmidecode
        dnsrecon
        door-knocker
        dosfstools
        dot2tex
        dvb-apps
        e2fsprogs
        e2tools
        efibootmgr
        efivar
        egypt
        elf-dissector
        eloquent
        emblem
        envfs
        erofs-utils
        esptool
        etherape
        exfatprogs
        exiftool
        extract-dtb
        f2fs-tools
        fastlane
        fdk_aac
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
        fuse-overlayfs
        fuse3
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
        gnutar
        go-mtpfs
        go2tv
        goldendict-ng
        google-lighthouse
        gphoto2fs
        gpu-viewer
        graphviz
        grpc_cli
        gtk-frdp
        gtkhash
        gucharmap
        gzip
        halftone
        hashes
        heaptrack
        hfsprogs
        hfsutils
        hieroglyphic
        horizon-eda
        hstsparser
        httpdirfs
        hw-probe
        hyprmag
        hyprshutdown
        hyprtoolkit
        ifuse
        imagemagickBig
        inetutils
        inkscape-with-extensions
        inotify-tools
        interception-tools
        iplookup-gtk
        jfsutils
        jmol
        jq
        jxrlib
        karlender
        kdiff3
        kotlin
        krapslog
        krename
        krita
        krita-plugin-gmic
        kronometer
        labplot
        lenspect
        letterpress
        lha
        libaom
        libde265
        libfreeaptx
        libilbc
        libimobiledevice
        liblc3
        libnotify
        libogg
        libopus
        libsixel
        libultrahdr
        libva-utils
        libvpx
        linux-exploit-suggester
        livecaptions
        llmfit
        logtop
        lorem
        lsb-release
        lsof
        luminance
        lvm2
        lynis
        lyto
        lyx
        lzham
        macchanger
        mailcap
        mergerfs
        mesa-demos
        metadata-cleaner
        metronome
        mfcuk
        mfoc
        monkeys-audio
        morphosis
        mousam
        mp3fs
        mtools
        mtr-gui # mtr --gtk
        nethogs
        newsflash
        nilfs-utils
        nixoscope
        noaa-apt
        normcap
        ntfs3g
        ntfsprogs-plus
        nurl
        oha
        openafs
        openai-whisper
        openapv
        opencore-amr
        openh264
        openjpeg
        openssl
        otree
        packet
        paleta
        pana
        paper-clip
        parallel-full
        patchelf
        pbzx
        pciutils
        pdfarranger
        pev
        picard
        picard-tools
        platformio
        play
        poop # POOP = Performance Optimizer Observation Platform
        powershell
        procps
        profile-cleaner
        progress
        protocol
        proton-vpn
        psmisc
        qalculate-gtk
        qdirstat
        qr-backup
        qsstv
        qtrvsim
        raider
        rdap
        rp-pppoe
        rpi-imager
        rpmextract
        runme
        sbc
        sbom2dot
        sbomnix
        schroedinger
        scorecard
        seer # seergdb
        selectdefaultapplication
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
        squashfuse
        srain
        sslscan
        steam-run-free
        stellarium
        strace
        strace-analyzer
        subfinder
        svt-av1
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
        udftools
        unarc
        undollar
        unhide-gui
        universal-android-debloater # uad-ng
        unix-privesc-check
        unzip
        updog
        upnp-router-control
        upscayl
        util-linux
        valgrind
        valuta
        video2x
        vorbis-tools
        vulnix
        wafw00f
        wayback_machine_downloader
        wayback-machine-archiver
        waycheck
        wayland-utils
        webfont-bundler
        webp-pixbuf-loader
        websocat
        wev
        whatfiles
        which
        whois
        wildcard
        windowtolayer
        woeusb-ng
        wvkbd # wvkbd-mobintl
        xar
        xeol
        xfs-undelete
        xfsdump
        xfsprogs
        xfstests
        xoscope
        xvidcore
        xz
        yuview
        zenmap
        zfs
        zip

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

        (p7zip.override {
          enableUnfree = config.nixpkgs.config.allowUnfree; # Includes RAR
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

      ++ [
        config.hardware.firmware
      ]

      ++ config.boot.extraModulePackages
      ++ config.hardware.graphics.extraPackages
      ++ config.hardware.graphics.extraPackages32

      ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
        with pkgs;
        [
          megasync # Open Source
          rar
          unrar
        ]
      );

    pathsToLink = [
      "/share/applications"
    ];

    sessionVariables = {
      EGL_PLATFORM = "wayland";
      GDK_BACKEND = "wayland";
      SDL_VIDEODRIVER = "wayland";
      ANKI_WAYLAND = 1;
      _JAVA_AWT_WM_NONREPARENTING = "1";
    };

    shellAliases = {
      clean_optimise_upgrade = "sudo nh clean all && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";
      clean_repair_optimise_upgrade = "sudo nh clean all && sudo nix-store --verify --check-contents --repair && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";
    };

    enableDebugInfo = false;
  };

  users = {
    enforceIdUniqueness = true;
    mutableUsers = true;
    manageLingering = true;

    motd = "Welcome to ${config.networking.fqdn}";

    users = {
      root = {
        enable = true;

        isSystemUser = true;
        isNormalUser = false;

        createHome = true;
        homeMode = "700";

        linger = true;
      };

      normal = {
        enable = true;

        isSystemUser = false;
        isNormalUser = true;

        createHome = true;
        homeMode = "700";

        uid = 1000;
        name = "normal";
        description = "Abdullah As-Sadeed"; # Full Name

        extraGroups = [
          "adm"
          "cdrom"
          "dialout"
          "disk"
          "input"
          "lp"
          "plugdev"
          "render"
          "tty"
          "users"
          "uucp"
          "video"
          "wheel"
        ];

        linger = true;

        useDefaultShell = true;
      };
    };
  };

  home-manager = {
    sharedModules = [
      {
        _class = "homeManager";

        services.poweralertd.enable = true;

        catppuccin.hyprtoolkit = {
          enable = config.catppuccin.enable;

          flavor = config.catppuccin.flavor;
          accent = config.catppuccin.accent;
        };
      }
    ];

    users = {
      # root = { };
      normal = { };
    };
  };
}
