# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        home.pointerCursor = {
          enable = true;

          name = "catppuccin-${config.catppuccin.flavor}-${config.catppuccin.accent}-cursors";
          # package = config.catppuccin.sources.cursors."${config.catppuccin.flavor}${pkgs.lib.toSentenceCase config.catppuccin.accent}"; # Already Defined by Catppuccin
          size = builtins.floor (config.customOptions.factorOfSize * 3.0);

          x11.enable = config.programs.hyprland.xwayland.enable;

          gtk = {
            enable = true;
            size =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".home.pointerCursor.size;
          };

          dotIcons.enable = true;
        };

        wayland.windowManager.hyprland.settings.config.cursor = {
          invisible = false;
          hide_on_key_press = false;
          hide_on_tablet = false;
          hide_on_touch = true;

          no_hardware_cursors = 2; # 2 = Automatic (Disabled When Tearing)
          enable_hyprcursor = true;
          sync_gsettings_theme = true;

          no_warps = false;
          persistent_warps = true;
          warp_back_after_non_mouse_input = true;

          zoom_rigid = true;
          zoom_detached_camera = false;
          zoom_disable_aa = false;
        };

        gtk = {
          cursorTheme = {
            name =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".home.pointerCursor.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
              }".home.pointerCursor.package;
            size =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".home.pointerCursor.size;
          };

          gtk4.cursorTheme = {
            name =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.package;
            size =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.size;
          };

          gtk3.cursorTheme = {
            name =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.package;
            size =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.size;
          };

          gtk2.cursorTheme = {
            name =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.package;
            size =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.cursorTheme.size;
          };
        };

        catppuccin.cursors = {
          enable = config.catppuccin.cursors.enable;

          flavor = config.catppuccin.flavor;
          accent = config.catppuccin.accent;
        };
      }
    ];

    catppuccin.cursors = {
      enable = config.catppuccin.enable;

      flavor = config.catppuccin.flavor;
      accent = config.catppuccin.accent;
    };

    environment.sessionVariables = {
      XCURSOR_THEME =
        config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".home.pointerCursor.name;
      XCURSOR_SIZE =
        config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".home.pointerCursor.size;
    };
  };
}
