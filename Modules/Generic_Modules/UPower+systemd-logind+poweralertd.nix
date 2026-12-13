# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot = {
      kernelParams = [
        "mem_sleep_default=deep" # cat /sys/power/mem_sleep
      ];

      zfs.unsafeAllowHibernation = true;
    };

    security.protectKernelImage = false; # Disabling Allows Hibernation

    systemd.sleep.settings.Sleep = {
      SuspendState = "mem"; # cat /sys/power/state

      HibernateDelaySec = "5m"; # 5 Minutes # Only For suspend-then-hibernate
    };

    services = {
      upower = {
        enable = true;
        package = (
          pkgs.upower.override {
            withDocs = config.documentation.enable;
            withIntrospection = true;

          }
        );

        ignoreLid = false;

        allowRiskyCriticalPowerAction = false;
        criticalPowerAction = "Hibernate";
      };

      logind = {
        enable = true;

        settings.Login = {
          HandleLidSwitch = "lock";
          HandleLidSwitchDocked = "lock";
          HandleLidSwitchExternalPower = "lock";

          HandleSuspendKey = "suspend";
          HandleSuspendKeyLongPress = "suspend";

          HandleHibernateKey = "hibernate";
          HandleHibernateKeyLongPress = "hibernate";

          HandlePowerKey = "poweroff";
          HandlePowerKeyLongPress = "poweroff";

          HandleRebootKey = "reboot";
          HandleRebootKeyLongPress = "reboot";
        };
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.poweralertd.enable = true;
      }
    ];
  };
}
