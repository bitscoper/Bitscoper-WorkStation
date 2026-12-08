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

    customOptions = {
      lutris.hardwareSpecificPaths.directoryOfLutrisPrefixes = "/home/normal/Games/Lutris_Prefixes";

      passwords = {
        password_1 = "*****************";
        password_2 = "*****************";
      };
    };
  };
}
