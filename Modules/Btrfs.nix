# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services = {
      btrfs.autoScrub.enable = false; # Will be Done Manually Instead

      fstrim.enable = false; # Will be Done Manually Instead
    };

    environment.systemPackages = with pkgs; [
      btrfs-assistant
      btrfs-heatmap
      btrfs-list
      btrfs-progs
      ntfs2btrfs
    ];
  };
}
