# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    hardware.usb-modeswitch.enable = true;

    networking.modemmanager = {
      enable = true;
      package = (
        pkgs.modemmanager.override {
          withIntrospection = true;
          withPolkit = config.security.polkit.enable;
          withSystemd = true;
        }
      );
    };

    environment.systemPackages = with pkgs; [
      modem-manager-gui
    ];
  };
}
