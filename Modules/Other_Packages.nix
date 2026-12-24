# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
let
  # stableNixPackages =
  #   import
  #     (fetchTarball {
  #       url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-26.11.tar.gz";
  #     })
  #     {
  #       config = config.nixpkgs.config;
  #     };
in
{
  _class = "nixos";

  config = {
    environment.systemPackages =
      with pkgs;
      [
        # metadata-cleaner # FIXME: Build Failure
        acl
        acpica-tools
        acpidump-all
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
        facter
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
        genealogos-cli
        gerbolyze
        gimp-with-plugins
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
        libnotify
        libsixel
        linphonePackages.linphone-desktop
        linux-exploit-suggester
        livecaptions
        lm_sensors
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
        memtester
        metronome
        mfcuk
        mfoc
        mokutil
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
        smartmontools
        songrec
        soundconverter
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
        time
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

        (handbrake.override {
          useFdk = true;
          useGtk = true;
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
        audex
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
  };
}
