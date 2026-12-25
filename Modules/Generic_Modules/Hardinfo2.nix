# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.overlays = [
      (final: previous: {
        hardinfo2 = previous.hardinfo2.override {
          printingSupport = config.services.printing.enable;
        };
      })
    ];

    boot.kernelModules = [
      "at24" # lsmod | grep at24 # SDR/DDR/DDR2/DDR3 SPD and I²C
      "ee1004" # lsmod | grep ee1004 # DDR4 SPD
      "spd5118" # lsmod | grep spd5118 # DDR5 SPD
    ];

    environment.systemPackages = with pkgs; [
      (writeShellScriptBin "hardinfo2" ''
        exec sudo -E ${pkgs.lib.getExe pkgs.hardinfo2} "$@"
      '')
    ];

    security.sudo.extraRules = [
      {
        users = [
          config.users.users."${config.customOptions.usernameOfTheNormalUser}".name
        ];

        commands = [
          {
            command = pkgs.lib.getExe pkgs.hardinfo2;
            options = [
              "NOPASSWD"
              "SETENV"
            ];
          }
        ];
      }
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        xdg.desktopEntries = {
          hardinfo2 =
            let
              desktopFile = "${pkgs.hardinfo2}/share/applications/hardinfo2.desktop";

              get =
                key:
                pkgs.runCommand "${key}_from_Hardinfo2_Desktop_File" { } ''
                  set -euo pipefail

                  ${pkgs.lib.getExe pkgs.python314FreeThreading} - << 'EOF' > $out
                  import configparser

                  parser = configparser.ConfigParser(strict=False)

                  parser.read("${desktopFile}")
                  value = parser.get("Desktop Entry", "${key}", fallback="")
                  print(value)
                  EOF
                '';
            in
            {
              type = pkgs.lib.strings.trim (builtins.readFile (get "Type"));
              categories = pkgs.lib.splitString ";" (builtins.readFile (get "Categories"));

              name = builtins.readFile (get "Name");
              icon = "${pkgs.hardinfo2}/share/icons/hicolor/scalable/apps/hardinfo2.svg";
              comment = builtins.readFile (get "Comment");

              exec = builtins.readFile (get "Exec"); # Calls the same binary as the output of writeShellScriptBin in config.environment.systemPackages
              terminal = builtins.fromJSON (
                pkgs.lib.strings.toLower (pkgs.lib.strings.trim (builtins.readFile (get "Terminal")))
              );
              startupNotify = builtins.fromJSON (
                pkgs.lib.strings.toLower (pkgs.lib.strings.trim (builtins.readFile (get "StartupNotify")))
              );

              settings = {
                Keywords = builtins.readFile (get "Keywords");
              };
            };
        };
      }
    ];
  };
}
