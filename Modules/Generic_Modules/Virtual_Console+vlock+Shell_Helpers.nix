# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    console = {
      enable = true;

      keyMap = "us";
      useXkbConfig = config.programs.hyprland.xwayland.enable;

      earlySetup = true;
    };

    catppuccin.tty = {
      enable = config.console.enable;

      flavor = config.catppuccin.flavor;
    };

    boot.consoleLogLevel = 4; # 4 = KERN_WARNING

    environment.systemPackages = with pkgs; [
      vlock

      daemon
      parallel-full
      poop # POOP = Performance Optimizer Observation Platform
      time
      tsukae
      undollar
      which
    ];

    security.pam = {
      services = {
        login = {
          rootOK = false;

          unixAuth = true;
          fprintAuth = true;

          allowNullPassword = pkgs.lib.mkForce false;
          logFailures = true;
          nodelay = false;

          enableGnomeKeyring = config.services.gnome.gnome-keyring.enable;

          gnupg = {
            enable =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.gpg.enable;
            storeOnly = false;
            noAutostart = false;
          };

          showMotd = true;
        };

        vlock = {
          unixAuth = true;
          fprintAuth = true;

          allowNullPassword = pkgs.lib.mkForce false;
          logFailures = true;
          nodelay = false;

          showMotd = true;
        };
      };
    };
  };
}
