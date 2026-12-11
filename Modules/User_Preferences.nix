# By Abdullah As-Sadeed

# Under Development

{
  config,
  pkgs,
  ...
}:
{
  options = {
    customOptions.passwords = {
      password_1 = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Password 1";
        default = "";
        example = "";
      };

      password_2 = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Password 2";
        default = "";
        example = "";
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

        services.gpg-agent.sshKeys = [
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
