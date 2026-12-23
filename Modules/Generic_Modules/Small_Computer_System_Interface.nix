# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot = {
      kernelModules = [
        "ahci" # lsmod | grep ahci
        "sd_mod" # lsmod | grep sd_mod
        "sr_mod" # lsmod | grep sr_mod
      ];

      kernelParams = [
        "libata.force=nolpm"
      ];
    };

    powerManagement.scsiLinkPolicy = "max_performance";

    hardware.block.scheduler."sd[a-z]" = "none";

    environment.systemPackages = with pkgs; [
      hdparm
      lsscsi
    ];
  };
}
