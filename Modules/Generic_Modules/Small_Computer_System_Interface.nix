# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot.kernelModules = [
      "ahci" # lsmod | grep ahci
      "sd_mod" # lsmod | grep sd_mod
    ];

    powerManagement.scsiLinkPolicy = "max_performance";

    hardware.block.scheduler."sd[a-z]" = "none";

    environment.systemPackages = with pkgs; [
      hdparm
      lsscsi
    ];
  };
}
