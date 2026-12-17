# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:

{
  nixpkgs.overlays = [
    (final: previous: {
      qdm = previous.stdenv.mkDerivation rec {
        pname = "qdm";
        version = "1.0.3";

        src = builtins.fetchurl {
          url = "https://github.com/PBhadoo/QDM/releases/download/v${version}/Quantum.Download.Manager_${version}_amd64.deb";
        };

        nativeBuildInputs = with final; [
          autoPatchelfHook
          dpkg
          wrapGAppsHook3
        ];

        buildInputs = with final; [
          cairo
          dbus
          gdk-pixbuf
          glib
          gtk3
          libayatana-appindicator
          libGL
          libsoup_3
          libxkbcommon
          openssl
          pango
          stdenv.cc.cc.lib
          webkitgtk_4_1
        ];

        unpackPhase = ''
          runHook preUnpack

          dpkg-deb -x "$src" .

          runHook postUnpack
        '';

        installPhase = ''
          runHook preInstall

          mkdir --parents "$out/bin" "$out/share"

          cp -r usr/bin/. "$out/bin/"

          if [ -d usr/share ]; then
            cp -r usr/share/. "$out/share/"
          fi

          if [ -d "$out/share/applications" ]; then
            for desktop in "$out"/share/applications/*.desktop; do
              substituteInPlace "$desktop" --replace-fail "Exec=qdm" "Exec=$out/bin/qdm"
            done
          fi

          runHook postInstall
        '';

        preFixup = ''
          gappsWrapperArgs+=(
            --prefix PATH : "${
              final.lib.makeBinPath (
                with final;
                [
                  ffmpeg # FIXME: Not Being Discovered
                  yt-dlp
                ]
              )
            }"

            --prefix LD_LIBRARY_PATH : "${
              final.lib.makeLibraryPath (
                with final;
                [
                  glib
                  gtk3
                  libayatana-appindicator
                ]
              )
            }"
          )
        '';
      };
    })
  ];

  environment.systemPackages = with pkgs; [
    qdm
  ];
}
