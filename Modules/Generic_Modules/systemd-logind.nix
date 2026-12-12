# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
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

    services.logind.settings.Login = {
      killUserProcesses = true;

      lidSwitch = pkgs.lib.optionals config.services.upower.ignoreLid "ignore";
      lidSwitchDocked = pkgs.lib.optionals config.services.upower.ignoreLid "ignore";
      lidSwitchExternalPower = pkgs.lib.optionals config.services.upower.ignoreLid "ignore";

      suspendKey = "suspend";
      suspendKeyLongPress = "suspend";

      hibernateKey = "hibernate";
      hibernateKeyLongPress = "hibernate";

      powerKey = "poweroff";
      powerKeyLongPress = "poweroff";

      rebootKey = "reboot";
      rebootKeyLongPress = "reboot";
    };
  };
}
