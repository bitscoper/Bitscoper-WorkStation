# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    networking = {
      wireless = {
        enable = true;

        allowAuxiliaryImperativeNetworks = true;
        dbusControlled = config.services.dbus.enable;
        userControlled = true;

        enableHardening = true;
        fallbackToWPA2 = false;

        scanOnLowSignal = true;
      }; # wpa_supplicant

      networkmanager = {
        enable = true;
        package = (
          pkgs.networkmanager.override {
            withSystemd = true;
          }
        );
        plugins = with pkgs; [
          networkmanager-l2tp
          networkmanager-openvpn
          networkmanager-ssh
        ];

        ethernet.macAddress = "permanent";

        wifi = {
          backend = "wpa_supplicant";

          powersave = false;

          scanRandMacAddress = true;
          macAddress = "permanent";
        };

        dhcp = "internal";
        dns = "systemd-resolved";

        logLevel = "WARN";
      };

      useDHCP = pkgs.lib.optionals (config.networking.networkmanager.dhcp == "internal") false;
      dhcpcd.enable = pkgs.lib.optionals (config.networking.networkmanager.dhcp == "internal") false;
    };

    programs.nm-applet = {
      enable = true;
      package = pkgs.networkmanagerapplet;

      indicator = true;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.network-manager-applet = {
          enable = config.programs.nm-applet.enable;
          package = config.programs.nm-applet.package;
        };
      }
    ];

    environment.systemPackages = [
      config.programs.nm-applet.package # Also Provides nm-connection-editor
    ];

    users.users.normal.extraGroups = [
      "networkmanager"
      "nm-openvpn"
      "wpa_supplicant"
    ];
  };
}
