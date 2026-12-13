# By Abdullah As-Sadeed

{
  config,
  ...
}:
let
  catppuccinFlake = builtins.getFlake "github:catppuccin/nix/main";
in
{
  _class = "nixos";

  imports = [
    catppuccinFlake.nixosModules.catppuccin
  ];

  config = {
    catppuccin = {
      enable = true;

      enableReleaseCheck = true;
      cache.enable = true;

      autoEnable = true;
      flavor = "mocha";
      accent = "lavender";
    };

    home-manager.sharedModules = [
      catppuccinFlake.homeModules.catppuccin

      {
        _class = "homeManager";

        catppuccin = {
          enable = config.catppuccin.enable;

          enableReleaseCheck = config.catppuccin.enableReleaseCheck;
          cache.enable = config.catppuccin.cache.enable;

          autoEnable = config.catppuccin.autoEnable;
          flavor = config.catppuccin.flavor;
          accent = config.catppuccin.accent;
        };
      }
    ];
  };
}
