# By Abdullah As-Sadeed

# Under Development

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions = {
      usernameOfTheNormalUser = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Username of the Normal User";
        example = "bitscoper";
      };

      passwords = {
        password_1 = pkgs.lib.mkOption {
          type = pkgs.lib.types.str;
          internal = false;
          visible = true;
          readOnly = false;
          description = "Password 1";
        };

        password_2 = pkgs.lib.mkOption {
          type = pkgs.lib.types.str;
          internal = false;
          visible = true;
          readOnly = false;
          description = "Password 2";
        };
      };
    };
  };

  config = {
    networking = {
      domain = "local";
      hostName = "bitscoper-workstation";
    };

    customOptions.usernameOfTheNormalUser = "bitscoper";

    users.users."${config.customOptions.usernameOfTheNormalUser}" = {
      description = "Abdullah As-Sadeed";

      openssh.authorizedKeys.keys = pkgs.lib.mkForce [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyCljgFK8Gt5g6yUM/qhSzTn4l5OSC4yy6caTv9Qriq openpgp:0x60AD3C2E"
      ];
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.gpg.publicKeys = pkgs.lib.mkForce [
          {
            text = ''
              -----BEGIN PGP PUBLIC KEY BLOCK-----

              mDMEak5TYBYJKwYBBAHaRw8BAQdAYUD+vvk8edxoqLcERbF5mPIXguX6PiWxpWyu
              ki1e1RO0OUFiZHVsbGFoIEFzLVNhZGVlZCA8YWJkdWxsYWhfYXMtc2FkZWVkLmJk
              QHByb3Rvbm1haWwuY29tPoiNBBMWCAA1AhkBAp4BApsDFiEEadUcsbwO1TdENwdl
              D3cqvS35a9oFAmpPRNcECwkIBwIVCAMWAgECF4AACgkQD3cqvS35a9qvrQD6AjaG
              UM0UU4YK2ntYSRm+5g14NhBXzRrJZMsQJ2yWkkABAIPjg90Am5pKpnjvuOXdStpS
              CY/lLOk5vwK/fx46bxMAuDgEak5TYBIKKwYBBAGXVQEFAQEHQIg/dvjWgkC3s48A
              WIr9EBQ4Zi9p6D1GC+nzAMUsCGU8AwEIB4h4BBgWCAAJBYJqTlNgApsMACEJEA93
              Kr0t+WvaFiEEadUcsbwO1TdENwdlD3cqvS35a9poTAEA4WBCIP0LBxi+71pYWhJM
              x1ZHeDM0Ts/Tyrdsnwk5o/gA/jHK68ZiebkYHzx5FIA9+h/JBN2uB4Nr+oy8FYqj
              z2UPuDMEak5YexYJKwYBBAHaRw8BAQdA/IKWOAUrwa3mDrJQz+qFLNOfiXk5ILjL
              LpxpO/1CuKqIYQQYFggACQWCak5YewKbIAAKCRAPdyq9Lflr2onfAP9Xlckw9xxm
              Bo7yTcdVBV7w1guoJqLsPFia18aH9ZYBfgEAqMarIxgcXy4qICVBTTyX2fDlGU8d
              eKaWK+yHGvDYEQE=
              =wfgC
              -----END PGP PUBLIC KEY BLOCK-----
            '';

            trust = 5; # 5 = Ultimate
          }
        ];

        services.gpg-agent.sshKeys = pkgs.lib.mkForce [
          "557E8C1C26F6BB043872421E41E36054CD209324"
        ];

        programs = {
          git = {
            settings.user = {
              name = config.users.users."${config.customOptions.usernameOfTheNormalUser}".description;
              email = "abdullah_as-sadeed.bd@protonmail.com";
              signingKey = "0F772ABD2DF96BDA";
            };

            signing = {
              key =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
                }".programs.git.settings.user.signingKey;

              allowedSigners = ''
                ${
                  config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
                  }".programs.git.settings.user.email
                } namespaces="git" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyCljgFK8Gt5g6yUM/qhSzTn4l5OSC4yy6caTv9Qriq
              '';
            };
          };

          gh.hosts = {
            "github.com".user = "bitscoper";
            "gist.github.com".user = "bitscoper";
          };
        };

        home.file.".face.icon" = {
          enable = true;
          force = true;

          source = builtins.fetchurl {
            url = "https://github.com/bitscoper.png";
          };

          target = ".face.icon";
          executable = false;
        };
      }
    ];

    customOptions = {
      lutris = {
        hardwareSpecificPaths = {
          directoryOfLutrisPrefixes = "/home/${config.customOptions.usernameOfTheNormalUser}/Games/Lutris_Prefixes";
          directoryOfInstalledGameFiles = "/home/${config.customOptions.usernameOfTheNormalUser}/Games/Installed_Game_Files";
        };

        games = [
          rec {
            name = "Battlefield 4";
            lutrisSlug = "battlefield-4";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Battlefield_4/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Battlefield_4/";
            pathOfExecutable = "${workingDirectory}bf4.exe";
            arguments = "";
          }

          rec {
            name = "Battlefield: Bad Company 2";
            lutrisSlug = "battlefield-bad-company-2";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Battlefield_Bad_Company_2/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Battlefield_Bad_Company_2/";
            pathOfExecutable = "${workingDirectory}BFBC2Game.exe";
            arguments = "";
          }

          rec {
            name = "Call of Duty 2";
            lutrisSlug = "call-of-duty-2";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Call_of_Duty_2/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Call_of_Duty_2/";
            pathOfExecutable = "${workingDirectory}CoD2SP_s.exe";
            arguments = "";
          }

          rec {
            name = "Call of Duty 4: Modern Warfare";
            lutrisSlug = "call-of-duty-4-modern-warfare";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Call_of_Duty_4_Modern_Warfare/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Call_of_Duty_4_Modern_Warfare/";
            pathOfExecutable = "${workingDirectory}iw3sp.exe";
            arguments = "";
          }

          rec {
            name = "Call of Duty: Modern Warfare 2";
            lutrisSlug = "call-of-duty-modern-warfare-2";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Call_of_Duty_Modern_Warfare_2/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Call_of_Duty_Modern_Warfare_2/";
            pathOfExecutable = "${workingDirectory}iw4sp.exe";
            arguments = "";
          }

          rec {
            name = "Call of Duty: World at War";
            lutrisSlug = "call-of-duty-world-at-war";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Call_of_Duty_World_at_War/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Call_of_Duty_World_at_War/";
            pathOfExecutable = "${workingDirectory}CoDWaW.exe";
            arguments = "";
          }

          rec {
            name = "Need for Speed: Hot Pursuit";
            lutrisSlug = "need-for-speed-hot-pursuit";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Need_for_Speed_Hot_Pursuit/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Need_for_Speed_Hot_Pursuit/";
            pathOfExecutable = "${workingDirectory}NFS11.exe";
            arguments = "";
          }

          rec {
            name = "Titanfall 2";
            lutrisSlug = "titanfall-2";

            pathOfLutrisPrefix = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes}/Titanfall_2/";
            workingDirectory = "${config.customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles}/Titanfall_2/";
            pathOfExecutable = "${workingDirectory}Titanfall2.exe";
            arguments = "";
          }
        ];
      };

      passwords = {
        password_1 = "*****************";
        password_2 = "*****************";
      };
    };
  };
}
