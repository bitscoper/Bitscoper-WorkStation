# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    hardware.block = {
      scheduler = {
        "mmcblk[0-9]*" = "bfq";
        "nvme[0-9]*" = "none";
      };

      defaultScheduler = "none";
      defaultSchedulerExclude = "loop[0-9]*";
      defaultSchedulerRotational = "bfq";
    };
  };
}
