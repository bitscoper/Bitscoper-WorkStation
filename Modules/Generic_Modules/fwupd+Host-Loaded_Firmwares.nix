# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    hardware = {
      enableAllFirmware = config.nixpkgs.config.allowUnfree;
      enableRedistributableFirmware = true;
      firmwareCompression = "zstd";

      firmware = with pkgs; [
        linux-firmware
      ];
    };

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
        dmidecode
        efibootmgr
        efivar
        fwupd-efi
        gnome-firmware
        mokutil
        uefitool
      ];

      shellAliases = {
        start_fwupd_refresh = "sudo systemctl start fwupd-refresh.timer";
        stop_fwupd_refresh = "sudo systemctl stop fwupd-refresh.timer fwupd-refresh.service";
      };
    };

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "fwupd-refresh"
    ];
  };
}
