# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions = {
      nameOfExecutableOfFileManager = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Name of Executable of File Manager";
        default = "nautilus";
        example = "nautilus";
      };
    };
  };

  config = {
    customOptions.nameOfExecutableOfFileManager = "nautilus";

    nixpkgs.overlays = [
      (final: previous: {
        nautilus = previous.nautilus.overrideAttrs (oldAttributes: {
          buildInputs =
            oldAttributes.buildInputs
            ++ (with previous.gst_all_1; [
              (gstreamer.override {
                enableDocumentation = config.documentation.enable;
              })

              (gst-libav.override {
                enableDocumentation = config.documentation.enable;
              })

              (gst-plugins-bad.override {
                ajaSupport = true;
                bluezSupport = config.hardware.bluetooth.enable;
                enableDocumentation = config.documentation.enable;
                enableGplPlugins = true;
                enableZbar = true;
                guiSupport = true;
                ldacbtSupport = true;
                microdnsSupport = true;
                opencvSupport = true;
                openh264Support = true;
                webrtcAudioProcessingSupport = true;
              })

              (gst-plugins-base.override {
                enableAlsa = config.services.pipewire.alsa.enable;
                enableCdparanoia = true;
                enableDocumentation = config.documentation.enable;
                enableWayland = true;
              })

              (gst-plugins-good.override {
                enableDocumentation = config.documentation.enable;
                enableJack = true;
                enableWayland = true;
                gtkSupport = true;
                qt6Support = config.qt.enable;
              })

              (gst-plugins-ugly.override {
                enableDocumentation = config.documentation.enable;
                enableGplPlugins = true;
              })
            ]);
        });
      })
    ];

    environment = {
      systemPackages =
        with pkgs;
        [
          ffmpegthumbnailer
          gdk-pixbuf
          libavif
          libheif.bin
          libheif.out
          libjxl
          nautilus
          nautilus-python
          webp-pixbuf-loader
        ]
        ++ config.xdg.portal.extraPortals;

      pathsToLink = [
        "/share/thumbnailers"
        "/share/xdg-desktop-portal"
      ];
    };

    xdg = {
      portal.extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];

      mime.defaultApplications = {
        "inode/directory" = "org.gnome.Nautilus.desktop";
        "inode/mount-point" = "org.gnome.Nautilus.desktop";
      };
    };

    services = {
      gvfs = {
        enable = true;
        package = (
          pkgs.gvfs.override {
            gnomeSupport = false;
            udevSupport = config.services.udev.enable;
          }
        );
      };

      gnome.sushi.enable = true;
    };

    programs = {
      nautilus-open-any-terminal = {
        enable = true;
        terminal = config.customOptions.nameOfExecutableOfTerminalEmulator;
      };

      dconf.profiles.user.databases = [
        {
          lockAll = true;

          settings = {
            "org/gnome/desktop/privacy" = {
              remember-recent-files = false;
            };

            "org/gnome/nautilus/icon-view" = {
              captions = [
                "size"
                "date_modified"
                "none"
              ];
            };

            "org/gtk/gtk4/settings/file-chooser" = {
              show-hidden = true;
            };

            "org/gtk/settings/file-chooser" = {
              show-hidden = true;
              sort-directories-first = true;
            };
          };
        }
      ];
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        xdg.portal.extraPortals = config.xdg.portal.extraPortals;

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "XF86Explorer"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- org.gnome.Nautilus.desktop\")")
            ];
          }

          {
            _args = [
              "SUPER + F"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- org.gnome.Nautilus.desktop\")")
            ];
          }
        ];
      }
    ];
  };
}
