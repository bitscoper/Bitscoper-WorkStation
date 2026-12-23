# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    gtk.iconCache.enable = true;

    catppuccin.gtk.icon.enable = false; # Done Manually Instead

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        gtk = {
          enable = true;

          colorScheme = "dark";
          theme = {
            name = "catppuccin-${config.catppuccin.flavor}-${config.catppuccin.accent}-standard+normal";
            package = (
              pkgs.catppuccin-gtk.override {
                accents = [
                  config.catppuccin.accent
                ];
                size = "standard";
                tweaks = [
                  "normal"
                ];
                variant = config.catppuccin.flavor;
              }
            );
          };

          iconTheme = {
            name = "Papirus-Dark";
            package = (
              pkgs.papirus-icon-theme.override {
                color = "black";
              }
            );
          };

          gtk4 = {
            enable = true;

            colorScheme =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.colorScheme;
            theme = {
              name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.package;
            };

            iconTheme = {
              name =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.package;
            };
          };

          gtk3 = {
            enable = true;

            colorScheme =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.colorScheme;
            theme = {
              name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.package;
            };

            iconTheme = {
              name =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.package;
            };
          };

          gtk2 = {
            enable = true;

            theme = {
              name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.theme.package;
            };

            iconTheme = {
              name =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.name;
              package =
                config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.iconTheme.package;
            };
          };
        };

        catppuccin.gtk.icon.enable = config.catppuccin.gtk.icon.enable;
      }
    ];

    environment.sessionVariables.ADW_DISABLE_PORTAL = 1;

    programs.dconf.profiles.user.databases = [
      {
        lockAll = true;

        settings = {
          "org/gnome/desktop/interface" = {
            gtk-enable-primary-paste = true;
            monospace-font-name = "${config.customOptions.namesOfPreferredFonts.monospace} ${
              pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 1.5))
            }";
          };

          "org/gnome/desktop/wm/preferences" = {
            button-layout = "appmenu:minimize,maximize,close";
          };
        };
      }
    ];
  };
}
