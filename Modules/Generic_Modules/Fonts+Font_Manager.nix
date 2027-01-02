# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions.namesOfPreferredFonts = {
      sansSerif = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Name of Preferred Sans-serif Font";
        default = "Noto Sans";
        example = "Noto Sans";
      };

      serif = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Name of Preferred Serif Font";
        default = "Noto Serif";
        example = "Noto Serif";
      };

      emoji = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Name of Preferred Emoji Font";
        default = "Noto Color Emoji";
        example = "Noto Color Emoji";
      };

      monospace = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Name of Preferred Monospace Font";
        default = "NotoMono Nerd Font Mono";
        example = "NotoMono Nerd Font Mono";
      };
    };
  };

  config = {
    customOptions.namesOfPreferredFonts = {
      sansSerif = "NotoSans Nerd Font";
      serif = "NotoSerif Nerd Font";
      emoji = "Noto Color Emoji";
      monospace = "NotoMono Nerd Font Mono";
    };

    fonts = {
      enableDefaultPackages = false;
      enableGhostscriptFonts = false;
      packages =
        with pkgs;
        [
          noto-fonts
          noto-fonts-cjk-sans
          noto-fonts-cjk-serif
          noto-fonts-lgc-plus
          noto-fonts-color-emoji

          nerd-fonts.noto
        ]
        ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
          with pkgs;
          [
            corefonts
          ]
        );

      fontconfig = {
        enable = true;

        allowBitmaps = true;
        allowType1 = false;
        cache32Bit = true;

        defaultFonts = {
          sansSerif = [
            config.customOptions.namesOfPreferredFonts.sansSerif
          ];

          serif = [
            config.customOptions.namesOfPreferredFonts.serif
          ];

          emoji = [
            config.customOptions.namesOfPreferredFonts.emoji
          ];

          monospace = [
            config.customOptions.namesOfPreferredFonts.monospace
          ];
        };

        useEmbeddedBitmaps = false;
        antialias = true;

        hinting = {
          enable = true;

          autohint = false;
          style = "full";
        };

        subpixel = {
          rgba = "rgb";
          lcdfilter = "default";
        };

        includeUserConf = true;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        fonts.fontconfig = {
          enable = config.fonts.fontconfig.enable;

          defaultFonts = config.fonts.fontconfig.defaultFonts;

          antialiasing = config.fonts.fontconfig.antialias;
          hinting = pkgs.lib.optionals config.fonts.fontconfig.hinting.enable config.fonts.fontconfig.hinting.style;
          subpixelRendering = config.fonts.fontconfig.subpixel.rgba;
        };

        gtk = {
          font = {
            name = config.customOptions.namesOfPreferredFonts.sansSerif;
            package = pkgs.noto-fonts;
            size = builtins.floor (config.customOptions.factorOfSize * 1.5);
          };

          gtk4.font = {
            name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.package;
            size = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.size;
          };

          gtk3.font = {
            name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.package;
            size = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.size;
          };

          gtk2.font = {
            name = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.name;
            package =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.package;
            size = config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".gtk.font.size;
          };
        };

        qt = {
          qt6ctSettings.Fonts = {
            general = "\"${config.customOptions.namesOfPreferredFonts.sansSerif},${
              pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 1.5))
            },-1,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular,0,0\"";

            fixed = "\"${config.customOptions.namesOfPreferredFonts.monospace},${
              pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 1.5))
            },-1,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular,0,0\"";
          };

          qt5ctSettings.Fonts = {
            general =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
              }".qt.qt6ctSettings.Fonts.general;
            fixed =
              config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
              }".qt.qt6ctSettings.Fonts.fixed;
          };
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      font-manager
      fontfor
    ];

    xdg.mime.defaultApplications = {
      "application/vnd.ms-opentype" = "com.github.FontManager.FontViewer.desktop";
      "application/x-font-otf" = "com.github.FontManager.FontViewer.desktop";
      "application/x-font-ttf" = "com.github.FontManager.FontViewer.desktop";

      "font/*" = "com.github.FontManager.FontViewer.desktop";
    };
  };
}
