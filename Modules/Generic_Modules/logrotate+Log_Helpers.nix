# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.logrotate = {
      enable = true;

      allowNetworking = true;
      checkConfig = true;
    };

    environment.systemPackages = with pkgs; [
      krapslog
      logdy
      logtop
      smag
    ];
  };
}
