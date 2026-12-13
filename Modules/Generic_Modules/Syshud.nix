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

        services.syshud = {
          enable = true;
          package = pkgs.syshud;

          settings = {
            listeners = "keyboard,backlight,audio_in,audio_out";
            position = "bottom";
            orientation = "h";
            show-percentage = true;
            transition-time = config.customOptions.factorOfTransitionDuration;
            timeout = 2; # 2 Seconds
          };
        };
      }
    ];
  };
}
