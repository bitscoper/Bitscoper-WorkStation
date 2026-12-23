# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.udisks2 = {
      enable = true;
      package = pkgs.udisks;

      mountOnMedia = false;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.udiskie = {
          enable = true;
          package = pkgs.udiskie;

          tray = "always";

          automount = true;
          notify = true;

          settings = {
            program_options = {
              menu = "nested";

              terminal = "uwsm-app -- ${config.customOptions.nameOfExecutableOfTerminalEmulator} ${config.customOptions.workingDirectoryFlagOfTerminalEmulator}";
              file_manager = "uwsm-app -- xdg-open";

              password_cache = 5; # 5 Minutes

            };

            quickmenu_actions = "all";
          };
        };
      }
    ];

    environment.systemPackages = [
      config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".services.udiskie.package
    ];
  };
}
