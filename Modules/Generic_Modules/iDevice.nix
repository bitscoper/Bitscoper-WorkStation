# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.usbmuxd = {
      enable = true;
      package = pkgs.usbmuxd;
    };

    environment.systemPackages = with pkgs; [
      ideviceinstaller
      idevicerestore
      ifuse
      libideviceactivation
      libimobiledevice
    ];
  };
}
