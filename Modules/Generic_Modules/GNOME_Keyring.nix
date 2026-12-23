# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs = {
      nix-ld.libraries = with pkgs; [
        libsecret
      ];

      seahorse.enable = true;
    };

    services.gnome.gnome-keyring.enable = true;

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.gnome-keyring = {
          enable = config.services.gnome.gnome-keyring.enable;
          package = pkgs.gnome-keyring;

          components = [
            "pkcs11"
            "secrets"
          ];
        };
      }
    ];

    xdg.portal.extraPortals = [
      config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
      }".services.gnome-keyring.package
    ];

    environment.systemPackages = with pkgs; [
      gcr_4
      libsecret
    ];
  };
}
