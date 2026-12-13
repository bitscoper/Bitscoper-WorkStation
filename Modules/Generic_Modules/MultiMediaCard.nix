# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.overlays = [
      (final: previous: {
        f3-qt = previous.stdenv.mkDerivation {
          pname = "f3-qt";
          version = "master";

          src = fetchGit {
            url = "https://github.com/zwpwjwtz/f3-qt.git";
            ref = "master";
            submodules = true;
          };

          nativeBuildInputs = with previous.qt6; [
            qmake
            wrapQtAppsHook
          ];

          buildInputs = with previous; [
            f3
            qt6.qtbase
          ];

          installPhase = ''
            runHook preInstall

            install -Dm755 f3-qt -t $out/bin
            install -Dm644 f3-qt.desktop -t $out/share/applications
            install -Dm644 f3.png -t $out/share/pixmaps

            runHook postInstall
          '';

          postFixup = ''
            wrapProgram $out/bin/f3-qt --prefix PATH : ${
              previous.lib.makeBinPath (
                with previous;
                [
                  f3
                ]
              )
            }
          '';
        };
      })
    ];

    boot.kernelModules = [
      "mmc_block"
    ];

    hardware.block.scheduler."mmcblk[0-9]*" = "bfq";

    environment.systemPackages = with pkgs; [
      f3
      f3-qt
      mmc-utils
      rpi-imager
    ];
  };
}
