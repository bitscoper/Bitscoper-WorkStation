# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    hardware.sane = {
      enable = true;

      disabledDefaultBackends = [
        "escl"
      ];
      backends-package = (
        pkgs.sane-backends.override {
          withSystemd = true;
        }
      );
      extraBackends = with pkgs; [
        sane-airscan
      ];

      openFirewall = true;
    };

    services = {
      ipp-usb.enable = true;

      udev.packages = with pkgs; [
        sane-airscan
      ];

      saned.enable = true;
    };

    users.users.normal.extraGroups = [
      "lp"
      "scanner"
    ];

    environment.systemPackages = with pkgs; [
      naps2
    ];
  };
}
