# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  config = {
    boot.kernelParams = [
      "rd.udev.log_level=err"
      "udev.log_level=err"
      "udev.log_priority=err"
    ];

    services.udev.enable = true;

    environment.systemPackages = config.services.udev.packages;
  };
}
