# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    zramSwap = {
      enable = true;

      priority = 32767; # Highest Possible Value for config.swapDevices.*.priority

      swapDevices = 1;
      memoryMax = null;
      memoryPercent = 100; # 100%

      algorithm = "zstd";
    };

    services.zram-generator = {
      enable = config.zramSwap.enable;
      package = pkgs.zram-generator;
    };
  };
}
