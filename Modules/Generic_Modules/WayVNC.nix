# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.wayvnc = {
      enable = true;
      package = pkgs.wayvnc;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.wayvnc = {
          enable = config.programs.wayvnc.enable;
          package = config.programs.wayvnc.package;

          settings = {
            address = "0.0.0.0";
            port = 5901;
          };

          autoStart = false;
        };
      }
    ];
  };
}
