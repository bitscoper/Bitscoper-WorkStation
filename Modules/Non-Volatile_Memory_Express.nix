# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    boot.kernelModules = [
      "nvme" # lsmod | grep nvme
    ];

    environment.systemPackages = with pkgs; [
      nvme-cli
    ];
  };
}
