# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.overlays = [
      (final: previous: {
        catppuccin-grub =
          (previous.catppuccin-grub.override {
            flavor = config.catppuccin.flavor;
          }).overrideAttrs
            (oldAttributes: {
              postInstall = (oldAttributes.postInstall or "") + ''
                cp ${config.customOptions.pathOfThemedBgrtPngFile} $out/background.png

                rm -f $out/logo.png
                sed -i '/# Logo image/,+5d' $out/theme.txt
              '';
            });
      })
    ];

    boot.loader = {
      efi.canTouchEfiVariables = !config.boot.loader.grub.efiInstallAsRemovable;

      grub = {
        enable = true;

        efiSupport = true;
        efiInstallAsRemovable = true;
        device = "nodev";

        copyKernels = true;

        fsIdentifier = "uuid";
        enableCryptodisk = true;
        zfsSupport = true;

        gfxmodeEfi = "${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.width)}x${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.height)},auto";
        gfxpayloadEfi = "keep";
        splashMode = "normal";

        theme = "${pkgs.catppuccin-grub}/";
        splashImage = pkgs.lib.mkForce config.customOptions.pathOfThemedBgrtPngFile;

        configurationLimit = 100;
        extraEntriesBeforeNixOS = false;

        memtest86 = {
          enable = true;

          params = [
            "btrace"
          ];
        };

        useOSProber = false;

        forceInstall = false;

        timeoutStyle = "hidden"; # Press F4 for Menu
      };

      timeout = 0; # 0 Second
    };

    catppuccin.grub.enable = false; # Done Manually Instead
  };
}
