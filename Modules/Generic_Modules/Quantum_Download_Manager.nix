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
            mkdir --parents "$out/libexec"
            mv "$out/bin/qdm" "$out/libexec/qdm-real"

            cat > "$out/bin/qdm" <<'EOF'
          #!${final.runtimeShell}
          set -euo pipefail

          data_home_directory="''${XDG_DATA_HOME:-$HOME/.local/share}"
          tools_directory="$data_home_directory/com.parveenbhadoo.qdm/tools"

          mkdir --parents "$tools_directory"

          ln -sfn "${final.lib.getExe final.yt-dlp}" "$tools_directory/yt-dlp"
          ln -sfn "${final.lib.getExe final.ffmpeg-full}" "$tools_directory/ffmpeg"

          exec @QDM_REAL@ "$@"
          EOF

            substituteInPlace "$out/bin/qdm" --replace-fail '@QDM_REAL@' "$out/libexec/qdm-real"

            chmod +x "$out/bin/qdm"

            gappsWrapperArgs+=(
              --prefix PATH : "${
                final.lib.makeBinPath (
                  with final;
                  [
                    ffmpeg-full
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
