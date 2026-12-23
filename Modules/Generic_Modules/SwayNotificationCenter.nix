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

        services.swaync = {
          enable = true;
          package = pkgs.swaynotificationcenter;
        };

        catppuccin.swaync = {
          enable =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".services.swaync.enable;

          flavor = config.catppuccin.flavor;

          font = config.customOptions.namesOfPreferredFonts.sansSerif;
          fontSize = pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 1.5));
        };
      }
    ];
  };
}
