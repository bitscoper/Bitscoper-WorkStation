# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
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
