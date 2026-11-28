# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services.fwupd = {
      enable = true;
      package = (
        pkgs.fwupd.override {
          enablePassim = false;
        }
      );
    };

    systemd.timers.fwupd-refresh.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

    environment = {
      systemPackages = with pkgs; [
        fwupd-efi
        gnome-firmware
      ];

      shellAliases = {
        start_fwupd_refresh = "sudo systemctl start fwupd-refresh.timer";
        stop_fwupd_refresh = "sudo systemctl stop fwupd-refresh.timer fwupd-refresh.service";
      };
    };

    users.users.normal.extraGroups = [
      "fwupd-refresh"
    ];
  };
}
