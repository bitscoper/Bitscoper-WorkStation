# By Abdullah As-Sadeed

{
  config,
  lib,
  modulesPath,
  options,
  pkgs,
  ...
}:
let
  homeManagerFlake = builtins.getFlake "github:nix-community/home-manager/master";

  fontPreferences = {
    monospace = "NotoMono Nerd Font Mono";
    sansSerif = "NotoSans Nerd Font";
    serif = "NotoSerif Nerd Font";
    emoji = "Noto Color Emoji";
  };

  wallpaperFile = builtins.fetchurl {
    url = "https://raw.githubusercontent.com/Shavanced/ame-quattro/refs/heads/main/backgrounds/21330483-catppuccin-mocha.png";
  };

  designFactor = 8.0;
  transitionDuration = 400; # 400 Milliseconds
in
{
  _class = "nixos";

  _module.args = {
    inherit
      designFactor
      fontPreferences
      transitionDuration
      wallpaperFile
      ;
  };

  imports = [
    homeManagerFlake.nixosModules.home-manager

    ./Modules/Advanced_Configuration_and_Power_Interface.nix
    ./Modules/AppImage.nix
    ./Modules/Avahi.nix
    ./Modules/bat.nix
    ./Modules/BlueZ.nix
    ./Modules/Boot_Graphics_Resource_Table.nix
    ./Modules/brightnessctl.nix
    ./Modules/Btrfs.nix
    ./Modules/Catppuccin.nix
    ./Modules/chrony.nix
    ./Modules/Cine.nix
    ./Modules/cliphist.nix
    ./Modules/Cockpit.nix
    ./Modules/command-not-found.nix
    ./Modules/Contour.nix
    ./Modules/CPU-X.nix
    ./Modules/Curtail.nix
    ./Modules/D-Bus.nix
    ./Modules/direnv.nix
    ./Modules/Evince.nix
    ./Modules/Exhibit.nix
    ./Modules/Fastfetch.nix
    ./Modules/Fcitx_5.nix
    ./Modules/fdroidcl.nix
    ./Modules/FFmpeg.nix
    ./Modules/Firefox.nix
    ./Modules/Flutter.nix
    ./Modules/Font_Manager.nix
    ./Modules/fprintd.nix
    ./Modules/fwupd.nix
    ./Modules/Git.nix
    ./Modules/GNOME_Keyring.nix
    ./Modules/GNOME_Virtual_File_System.nix
    ./Modules/GNU_Bash.nix
    ./Modules/GNU_GRand_Unified_Bootloader.nix
    ./Modules/GnuPG.nix
    ./Modules/GPSd.nix
    ./Modules/GStreamer.nix
    ./Modules/GTK.nix
    ./Modules/Hardinfo2.nix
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
    ./Modules/Kubernetes.nix
    ./Modules/LibreOffice.nix
    ./Modules/libvirt.nix
    ./Modules/logrotate.nix
    ./Modules/Loupe.nix
    ./Modules/Lutris.nix
    ./Modules/MariaDB.nix
    ./Modules/Nautilus.nix
    ./Modules/NetworkManager.nix
    ./Modules/nix-index.nix
    ./Modules/Nix.nix
    ./Modules/Nocturne.nix
    ./Modules/nwg-bar.nix
    ./Modules/nwg-drawer.nix
    ./Modules/Ollama.nix
    ./Modules/Open_Broadcaster_Software_Studio.nix
    ./Modules/OpenCode.nix
    ./Modules/OpenDM.nix
    ./Modules/OpenSSH.nix
    ./Modules/PeaZip.nix
    ./Modules/PHP.nix
    ./Modules/PipeWire.nix
    ./Modules/Playerctl.nix
    ./Modules/Plymouth.nix
    ./Modules/Podman.nix
    ./Modules/polkit.nix
    ./Modules/PostgreSQL.nix
    ./Modules/qBittorrent.nix
    ./Modules/Qt.nix
    ./Modules/Resources.nix
    ./Modules/Rofi.nix
    ./Modules/rtl-sdr.nix
    ./Modules/Simple_Desktop_Display_Manager.nix
    ./Modules/smartd.nix
    ./Modules/Starship.nix
    ./Modules/Sudo.nix
    ./Modules/SwayNotificationCenter.nix
    ./Modules/sysctl.nix
    ./Modules/SysD_Manager.nix
    ./Modules/Syshud.nix
    ./Modules/systemd.nix
    ./Modules/Tailscale.nix
    ./Modules/Tor.nix
    ./Modules/udev.nix
    ./Modules/udiskie.nix
    ./Modules/UDisks2.nix
    ./Modules/Ungoogled_Chromium.nix
    ./Modules/Universal_Wayland_Session_Manager.nix
    ./Modules/UPower.nix
    ./Modules/Ventoy.nix
    ./Modules/vivid.nix
    ./Modules/VSCodium.nix
    ./Modules/Waybar.nix
    ./Modules/Waydroid.nix
    ./Modules/Wayscriber.nix
    ./Modules/WayVNC.nix
    ./Modules/Wireshark.nix
    ./Modules/xdg-desktop-portal-gtk.nix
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

    # activationScripts = { };
    # userActivationScripts = { };

    stateVersion = "26.11"; # First: 24.05
  };

  boot = {
    kernel = {
      enable = true;
    };

    kernelPackages = pkgs.linuxPackages_zen;

    extraModulePackages = with config.boot.kernelPackages; [
      # openafs # FIXME: Build Failure
      # zfs_2_4 # BUG: Marked as Broken
      apfs
      bcachefs
      cpupower
      mm-tools
      systemd
      tmon
      turbostat
    ];

    hardwareScan = true;

    kernelModules = [
      "ahci" # lsmod | grep ahci
      "nvme" # lsmod | grep nvme
      "sd_mod" # lsmod | grep sd_mod
      "usbhid" # lsmod | grep usbhid
      "xhci_pci" # lsmod | grep xhci_pci
    ];

    kernelParams = [
      "boot.shell_on_fail"
      "mitigations=auto"
    ];

    initrd = {
      enable = true;

      kernelModules = config.boot.kernelModules;
      availableKernelModules = [
        "usb_storage" # lsmod | grep usb_storage
      ];

      network.enable = true;
    };

    tmp = {
      cleanOnBoot = true;
    };

    kexec.enable = true;

    consoleLogLevel = 4; # 4 = KERN_WARNING
  };

  powerManagement = {
    enable = true;

    scsiLinkPolicy = "max_performance";

    # powerUpCommands = '''';
    # bootCommands = '''';
    # resumeCommands = '''';
    # powerDownCommands = '''';
  };

  hardware = {
    enableAllFirmware = config.nixpkgs.config.allowUnfree;
    enableRedistributableFirmware = true;
    firmware = with pkgs; [
      linux-firmware
    ];

    firmwareCompression = "zstd";

    block = {
      scheduler = {
        "mmcblk[0-9]*" = "bfq";
        "nvme[0-9]*" = "none";
      };

      defaultScheduler = "none";
      defaultSchedulerExclude = "loop[0-9]*";
      defaultSchedulerRotational = "bfq";
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

  systemd.tmpfiles.rules = [
    "L+ /lib/modules/ - - - - /run/current-system/kernel-modules/lib/modules/"
  ];

  security = {
    allowSimultaneousMultithreading = true;
    forcePageTableIsolation = true;

    tpm2.enable = true;

    lockKernelModules = false;

    rtkit.enable = true;

    pam = {
      mount = {
        enable = true;

        createMountPoints = true;
        removeCreatedMountPoints = true;

        logoutHup = true;
        logoutTerm = false;
        logoutKill = false;

        logoutWait = 0;
      };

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

    enableWrappers = true;

    audit = {
      enable = true;
      package = (
        pkgs.audit.override {
          enablePython = true;
        }
      );

      failureMode = "printk";
      rateLimit = 0; # 0 = Unlimited
    };

    auditd = {
      enable = true;
      package = config.security.audit.package;
    };
  };

  networking = {
    enableIPv6 = true;

    domain = "local";
    hostName = "bitscoper-workstation";
    fqdn = "${config.networking.hostName}.${config.networking.domain}";

    wireless = {
      dbusControlled = config.services.dbus.enable;
      userControlled = true;
      enableHardening = true;
    };

    useDHCP = if config.networking.networkmanager.dhcp == "internal" then false else true;
    dhcpcd.enable = false;

    firewall = {
      enable = true;

      allowPing = true;
    };
  };

  services = {
    das_watchdog.enable = true;

    fstrim.enable = false; # Will be Done Manually Instead

    colord.enable = true;

    accounts-daemon.enable = true;

    sysstat = {
      enable = true;
    };
  };

  programs = {
    nix-ld = {
      enable = true;
      package = pkgs.nix-ld;

      libraries =
        options.programs.nix-ld.libraries.default
        ++ (with pkgs; [
          glib.out
          llvmPackages.stdenv.cc.cc.lib
          sqlite
          stdenv.cc
          stdenv.cc.cc.lib
        ]);
    };

    nh = {
      enable = true;
      package = pkgs.nh;

      clean.enable = false; # Will be Done Manually Instead
    };

    usbtop.enable = true;

    nano.enable = false;

    dconf = {
      enable = true;

      profiles.user.databases = [
        {
          lockAll = true;

          settings = {
            "org/gnome/desktop/privacy" = {
              remember-recent-files = false;
            };
          };
        }
      ];
    };

    partition-manager = {
      enable = true;
      package = pkgs.kdePackages.partitionmanager;
    };

    k3b.enable = true;

    localsend = {
      enable = true;
      package = pkgs.localsend;

      openFirewall = true;
    };
  };

  fonts = {
    enableDefaultPackages = false;
    enableGhostscriptFonts = false;
    packages =
      with pkgs;
      [
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif
        noto-fonts-color-emoji
        noto-fonts-lgc-plus
      ]
      ++ [
        config.home-manager.users.normal.gtk.font.package
      ]
      ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
        with pkgs;
        [
          corefonts
        ]
      );

    fontconfig = {
      enable = true;

      allowBitmaps = true;
      allowType1 = false;
      cache32Bit = true;

      defaultFonts = {
        monospace = [
          fontPreferences.monospace
        ];

        sansSerif = [
          fontPreferences.sansSerif
        ];

        serif = [
          fontPreferences.serif
        ];

        emoji = [
          fontPreferences.emoji
        ];
      };

      useEmbeddedBitmaps = false;
      antialias = true;

      hinting = {
        enable = true;

        autohint = false;
        style = "full";
      };

      subpixel = {
        rgba = "rgb";
        lcdfilter = "default";
      };

      includeUserConf = true;
    };
  };

  environment = {
    enableAllTerminfo = true;

    homeBinInPath = true;
    localBinInPath = true;

    stub-ld.enable = true;

    systemPackages =
      with pkgs;
      [
        # darling-dmg # BUG: Marked as Broken
        # python314Packages.pymobiledevice3 # BUG: Marked as Broken
        # reiser4progs # BUG: Marked as Broken
        acl
        act
        actionlint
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
        codeowners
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
        cyclonedx-python
        daemon
        darktable
        davfs2
        dbeaver-bin # To Use the GTK Theme: Window > Preferences > "User Interface" > Appearance > Uncheck "Enable theming"
        dconf-editor
        dconf2nix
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
        ffmpegthumbnailer
        file
        fileinfo
        filen-desktop
        findutils
        flare-floss
        flawz
        fontfor
        freerouting
        fritzing
        fuse-overlayfs
        fuse3
        gawd
        gawk
        gcc
        gcr_4
        gdk-pixbuf
        genealogos-cli
        gerbolyze
        gh
        gh-contribs
        gh-skyline
        gh2md
        ghatm
        ghrepo-stats
        gimp-with-plugins
        github-backup
        github-changelog-generator
        github-distributed-owners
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
        hdparm
        heaptrack
        hfsprogs
        hfsutils
        hieroglyphic
        horizon-eda
        hstsparser
        httpdirfs
        hw-probe
        hydra-check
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
        kernel-hardening-checker
        kernelshark
        kexec-tools
        kmod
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
        libavif
        libde265
        libfreeaptx
        libheif.bin
        libheif.out
        libilbc
        libimobiledevice
        libjxl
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
        lsscsi
        luminance
        lvm2
        lynis
        lyto
        lyx
        lzham
        macchanger
        mailcap
        markitdown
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
        ntfs2btrfs
        ntfs3g
        ntfsprogs-plus
        nurl
        nvme-cli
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
        rt-tests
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
        sof-tools
        songrec
        soundconverter
        spectre-meltdown-checker # sudo spectre-meltdown-checker
        speedtest
        spytrap-adb
        sqlite-analyzer
        squashfuse
        srain
        sslscan
        steam-run-free
        stellarium
        strace
        strace-analyzer
        streamlit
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
        usbutils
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
        wvkbd # wvkbd-mobintl
        xar
        xeol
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
        zizmor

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

        (python315FreeThreading.override {
          bluezSupport = config.hardware.bluetooth.enable;
          enableNoSemanticInterposition = true;
          enableOptimizations = true;
          mimetypesSupport = true;
          withExpat = true;
          withGdbm = true;
          withMpdecimal = true;
          withOpenssl = true;
          withReadline = true;
          withSqlite = true;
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
      ++ config.fonts.packages
      ++ config.hardware.graphics.extraPackages
      ++ config.hardware.graphics.extraPackages32
      ++ config.programs.nix-ld.libraries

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
      "/share/thumbnailers"
    ];

    variables = {
      GI_TYPELIB_PATH = pkgs.lib.mkForce "${pkgs.libportal}/lib/girepository-1.0:${pkgs.libportal-gtk4}/lib/girepository-1.0:GI_TYPELIB_PATH";
    };

    sessionVariables = {
      EGL_PLATFORM = "wayland";
      GDK_BACKEND = "wayland";
      SDL_VIDEODRIVER = "wayland";
      NIXOS_OZONE_WL = 1;
      ANKI_WAYLAND = 1;
      _JAVA_AWT_WM_NONREPARENTING = "1";

      XCURSOR_THEME = config.home-manager.users.normal.home.pointerCursor.name;
      XCURSOR_SIZE = config.home-manager.users.normal.home.pointerCursor.size;
    };

    shellAliases = {
      clean_optimise_upgrade = "sudo nh clean all && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";
      clean_repair_optimise_upgrade = "sudo nh clean all && sudo nix-store --verify --check-contents --repair && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";
    };

    # extraInit = '''';
    # loginShellInit = '''';
    # shellInit = '''';
    # interactiveShellInit = '''';

    enableDebugInfo = false;
  };

  catppuccin = {
    tty = {
      enable = config.catppuccin.enable;

      flavor = config.catppuccin.flavor;
    };

    cursors = {
      enable = config.catppuccin.enable;

      flavor = config.catppuccin.flavor;
      accent = config.catppuccin.accent;
    };
  };

  documentation = {
    enable = true;

    dev.enable = true;
    doc.enable = true;
    info.enable = true;

    man = {
      enable = true;

      man-db = {
        enable = true;
        package = pkgs.man-db;
      };

      cache = {
        enable = true;
        generateAtRuntime = true;
      };
    };

    nixos = {
      enable = true;

      includeAllModules = true;
      checkRedirects = true;

      options.warningsAreErrors = false;
    };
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
    useGlobalPkgs = true;
    useUserPackages = true;

    backupFileExtension = "bak";

    sharedModules = [
      {
        _class = "homeManager";

        home = {
          enableNixpkgsReleaseCheck = true;

          shell = {
            enableShellIntegration = true;
            enableBashIntegration = true;
          };

          pointerCursor = {
            enable = true;

            name = "catppuccin-${config.catppuccin.flavor}-${config.catppuccin.accent}-cursors";
            # package = config.catppuccin.sources.cursors."${config.catppuccin.flavor}${pkgs.lib.toSentenceCase config.catppuccin.accent}"; # Already Defined by Catppuccin
            size = builtins.floor (designFactor * 3.0);

            gtk = {
              enable = true;
              size = config.home-manager.users.normal.home.pointerCursor.size;
            };

            x11.enable = config.programs.hyprland.xwayland.enable;

            dotIcons.enable = true;
          };

          # sessionSearchVariables = { };

          # activation = { };

          enableDebugInfo = config.environment.enableDebugInfo;

          stateVersion = config.system.stateVersion; # First: 24.05
        };

        fonts.fontconfig = {
          enable = config.fonts.fontconfig.enable;

          defaultFonts = config.fonts.fontconfig.defaultFonts;

          antialiasing = config.fonts.fontconfig.antialias;
          hinting = pkgs.lib.optionals config.fonts.fontconfig.hinting.enable config.fonts.fontconfig.hinting.style;
          subpixelRendering = config.fonts.fontconfig.subpixel.rgba;
        };

        services = {
          poweralertd.enable = true;
        };

        programs = {
          mcp = {
            enable = true;

            servers = {
              codebase-memory-mcp = {
                enabled = true;

                command = "${pkgs.codebase-memory-mcp}/bin/codebase-memory-mcp";
              };

              context-mode = {
                enabled = true;

                command = "${pkgs.context-mode}/bin/context-mode";
              };

              crw-mcp = {
                enabled = true;

                command = "${pkgs.fastcrw}/bin/crw-mcp";
              };

              markitdown-mcp = {
                enabled = true;

                command = "${pkgs.markitdown-mcp}/bin/markitdown-mcp";
              };

              mcp-nixos = {
                enabled = true;

                command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
              };

              mcp-server-fetch = {
                enabled = true;

                command = "${pkgs.mcp-server-fetch}/bin/mcp-server-fetch";
              };

              mcp-server-sequential-thinking = {
                enabled = true;

                command = "${pkgs.mcp-server-sequential-thinking}/bin/mcp-server-sequential-thinking";
              };

              open-websearch = {
                enabled = true;

                command = "${pkgs.open-websearch}/bin/open-websearch";
                env = {
                  MODE = "stdio";
                  DEFAULT_SEARCH_ENGINE = "duckduckgo";
                };
              };
            };
          };

          matplotlib = {
            enable = true;

            config = {
              axes = {
                grid = true;
              };
            };
          };

          man = {
            enable = config.documentation.man.enable;
            package = config.documentation.man.man-db.package;
            man-db.enable = config.documentation.man.man-db.enable;

            generateCaches = config.documentation.man.cache.enable;
          };

          info = {
            enable = config.documentation.info.enable;
            package = pkgs.texinfoInteractive;
          };
        };

        catppuccin = {
          cursors = {
            enable = config.catppuccin.cursors.enable;

            flavor = config.catppuccin.flavor;
            accent = config.catppuccin.accent;
          };

          hyprtoolkit = {
            enable = config.catppuccin.enable;

            flavor = config.catppuccin.flavor;
            accent = config.catppuccin.accent;
          };
        };

        manual = {
          manpages.enable = true;
          html.enable = true;
          json.enable = false; # Not Needed
        };
      }
    ];

    users = {
      # root = { };
      normal = { };
    };

    verbose = true;
  }; # From homeManagerFlake
}
