# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.hypridle = {
      enable = true;
      package = pkgs.hypridle;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.hypridle = {
          enable = config.services.hypridle.enable;
          package = config.services.hypridle.package;

          settings = {
            general = {
              ignore_systemd_inhibit = false;
              ignore_wayland_inhibit = false;
              ignore_dbus_inhibit = false;

              lock_cmd = "pidof hyprlock || hyprlock";

              before_sleep_cmd = "loginctl lock-session";
            };

            listener = [
              {
                ignore_inhibit = false;

                timeout = 300; # 5 Minutes
                on-timeout = "loginctl lock-session";
              }
            ];
          };
        };
      }
    ];
  };
}
