# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    networking = {
      wireless = {
        enable = true;

        enableHardening = true;

        allowAuxiliaryImperativeNetworks = true;
        dbusControlled = config.services.dbus.enable;
        userControlled = true;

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

        logLevel = "WARN";
      };

      useDHCP = pkgs.lib.optionals (config.networking.networkmanager.dhcp == "internal") false;
      dhcpcd.enable = pkgs.lib.optionals (config.networking.networkmanager.dhcp == "internal") false;
    };

    systemd.services.NetworkManager-wait-online.enable = false;

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.network-manager-applet = {
          enable = config.programs.nm-applet.enable;
          package = config.programs.nm-applet.package;
        };
      }
    ];

    programs.nm-applet = {
      enable = true;
      package = pkgs.networkmanagerapplet;

      indicator = true;
    };

    environment.systemPackages =
      with pkgs;
      [
        rp-pppoe
      ]
      ++ [
        config.programs.nm-applet.package # Also Provides nm-connection-editor
      ];

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "networkmanager"
      "nm-openvpn"
      "wpa_supplicant"
    ];
  };
}
