# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services = {
      fprintd = {
        enable = true;
        package = if config.services.fprintd.tod.enable then pkgs.fprintd-tod else pkgs.fprintd;
      };

      dbus.packages = with pkgs; [
        fprintd
      ];
    };
  };
}
