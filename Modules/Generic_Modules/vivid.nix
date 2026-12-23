# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs = {
          vivid = {
            enable = true;
            package = pkgs.vivid;

            enableBashIntegration = true;

            colorMode = "24-bit";
            activeTheme = "catppuccin-${config.catppuccin.flavor}";
          };

          dircolors.enable =
            !config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.vivid.enable;
        };

        catppuccin.vivid = {
          enable =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.vivid.enable;

          flavor = config.catppuccin.flavor;
        };
      }
    ];

    environment.extraInit = ''
      export LS_COLORS="$(${
        pkgs.lib.getExe
          config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.vivid.package
      } generate ${
        config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
        }".programs.vivid.activeTheme
      })"
    '';
  };
}
