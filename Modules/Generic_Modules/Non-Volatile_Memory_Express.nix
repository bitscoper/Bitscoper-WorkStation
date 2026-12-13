# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot.kernelModules = [
      "nvme" # lsmod | grep nvme
    ];

    hardware.block.scheduler."nvme[0-9]*" = "none";

    environment.systemPackages = with pkgs; [
      nvme-cli
    ];
  };
}
