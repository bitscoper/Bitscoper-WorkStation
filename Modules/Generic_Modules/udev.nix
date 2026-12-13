# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  _class = "nixos";

  config = {
    boot.kernelParams = [
      "rd.udev.log_level=err"
      "udev.log_level=err"
    ];

    services.udev.enable = true;

    environment.systemPackages = config.services.udev.packages;
  };
}
