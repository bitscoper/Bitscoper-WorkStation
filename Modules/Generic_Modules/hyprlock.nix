# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.hyprlock = {
      enable = true;
      package = pkgs.hyprlock;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.hyprlock = {
          enable = config.programs.hyprlock.enable;
          package = config.programs.hyprlock.package;

          sourceFirst = true;

          settings = {
            general = {
              screencopy_mode = 0; # 0 = GPU Accelerated
              immediate_render = true;
              fractional_scaling = 2; # 2 = Automatic

              hide_cursor = false;

              ignore_empty_input = true;
              text_trim = false;
            };

            auth = {
              pam = {
                enabled = true;
                module = "hyprlock";
              };

              fingerprint = {
                enabled = true;

                ready_message = "Scan Fingerprint";
                present_message = "Scanning Fingerprint";
              };
            };

            animations = {
              enabled = true;
            };

            background = [
              {
                monitor = ""; # "" = All
                path = config.customOptions.pathOfWallpaperFile;
              }
            ];

            label = [
              {
                monitor = ""; # "" = All
                halign = "center";
                valign = "top";
                position = "0, -${
                  pkgs.lib.toString (
                    builtins.floor (config.customOptions.hardwareSpecificConfiguration.screen.height * 0.10)
                  )
                }";

                text_align = "center";
                font_family = config.customOptions.namesOfPreferredFonts.sansSerif;
                font_size = builtins.floor (config.customOptions.factorOfSize * 8.0);
                color = "\$text";
                text = "\$TIME12";
              }

              {
                monitor = ""; # "" = All
                halign = "center";
                valign = "bottom";
                position = "0, ${
                  pkgs.lib.toString (
                    builtins.floor (config.customOptions.hardwareSpecificConfiguration.screen.height * 0.04)
                  )
                }";

                text_align = "center";
                font_family = config.customOptions.namesOfPreferredFonts.sansSerif;
                font_size = builtins.floor (config.customOptions.factorOfSize * 1.5);
                color = "\$lavender";
                text = "\$FPRINTPROMPT";
              }
            ];

            input-field = [
              {
                monitor = ""; # "" = All
                halign = "center";
                valign = "bottom";
                position = "0, ${
                  pkgs.lib.toString (
                    builtins.floor (config.customOptions.hardwareSpecificConfiguration.screen.height * 0.10)
                  )
                }";

                size = "${pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 42.0))}, ${
                  pkgs.lib.toString (builtins.floor (config.customOptions.factorOfSize * 6.0))
                }";
                rounding = builtins.floor (config.customOptions.factorOfSize * 2.0);
                outline_thickness = 1;
                outer_color = "\$surface2";
                shadow_passes = 0; # 0 = Disabled

                inner_color = "\$mantle";

                hide_input = false;
                font_family = config.customOptions.namesOfPreferredFonts.sansSerif;
                font_color = "\$lavender";
                placeholder_text = "Enter Password for $DESC";
                dots_center = true;
                dots_rounding = -1;

                fade_on_empty = true;

                invert_numlock = false;
                capslock_color = "\$mauve";
                numlock_color = "\$mauve";
                bothlock_color = "\$mauve";

                check_color = "\$blue";
                fail_color = "\$red";
                fail_text = "$FAIL <b>($ATTEMPTS)</b>";
              }
            ];
          };
        };

        catppuccin.hyprlock = {
          enable =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
            }".programs.hyprlock.enable;

          flavor = config.catppuccin.flavor;
          accent = config.catppuccin.accent;

          useDefaultConfig = false;
        };
      }
    ];

    security.pam.services.hyprlock = {
      rootOK = false;

      unixAuth = true;
      fprintAuth = true;

      allowNullPassword = pkgs.lib.mkForce false;
      logFailures = true;
      nodelay = false;

      showMotd = true;
    };
  };
}
