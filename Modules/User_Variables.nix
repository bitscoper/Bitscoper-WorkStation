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
    customOptions.passwords = {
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

  config = {
    networking = {
      domain = "local";
      hostName = "bitscoper-workstation";
    };

    users.users = {
      root.openssh.authorizedKeys.keys = pkgs.lib.mkForce [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyCljgFK8Gt5g6yUM/qhSzTn4l5OSC4yy6caTv9Qriq openpgp:0x60AD3C2E"
      ];

      normal = {
        description = "Abdullah As-Sadeed";

        openssh.authorizedKeys.keys = pkgs.lib.mkForce config.users.users.root.openssh.authorizedKeys.keys;
      };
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
              name = config.users.users.normal.description;
              email = "abdullah_as-sadeed.bd@protonmail.com";
              signingKey = "0F772ABD2DF96BDA";
            };

            signing = {
              key = config.home-manager.users.normal.programs.git.settings.user.signingKey;

              allowedSigners = ''
                ${config.home-manager.users.normal.programs.git.settings.user.email} namespaces="git" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyCljgFK8Gt5g6yUM/qhSzTn4l5OSC4yy6caTv9Qriq
              '';
            };
          };

          gh.hosts = {
            "github.com".user = "bitscoper";
            "gist.github.com".user = "bitscoper";
          };
        };
      }
    ];

    customOptions = {
      lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes = "/home/normal/Games/Lutris_Prefixes";

      passwords = {
        password_1 = "*****************";
        password_2 = "*****************";
      };
    };
  };
}
