# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  options = {
    customOptions.pathOfWallpaperFile = pkgs.lib.mkOption {
      type = pkgs.lib.types.str;
      internal = false;
      visible = true;
      readOnly = false;
      description = "Path of Wallpaper File";
      default = "";
      example = "";
    };
  };

  config = {
    customOptions.pathOfWallpaperFile = builtins.fetchurl {
      url = "https://raw.githubusercontent.com/Shavanced/ame-quattro/refs/heads/main/backgrounds/21330483-catppuccin-mocha.png";
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.hyprpaper = {
          enable = true;
          package = pkgs.hyprpaper;

          settings = {
            ipc = "on";

            splash = false;

            wallpaper = {
              monitor = "";
              recursive = true;
              path = config.customOptions.pathOfWallpaperFile;
              fit_mode = "cover";
            };
          };
        };
      }
    ];
  };
}
