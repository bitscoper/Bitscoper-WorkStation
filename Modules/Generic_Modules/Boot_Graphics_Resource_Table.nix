# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
let
  themedBgrtPngFile =
    pkgs.runCommand "Themed_BGRT.png"
      {
        nativeBuildInputs = with pkgs; [
          imagemagickBig
        ];
      }
      ''
        set -euo pipefail

        magick BMP:${
          builtins.path {
            path = "/sys/firmware/acpi/bgrt/image";
            name = "bgrt.bmp";
          }
        } \
          -fuzz 16% \
          -transparent black \
          -background "#1e1e2e" \
          -resize ${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.width)}x${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.height)}\> \
          -gravity center \
          -extent ${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.width)}x${pkgs.lib.toString (config.customOptions.hardwareSpecificConfiguration.screen.height)} \
          $out
      '';
  # It assumes that the background color of BGRT is black and that 16% fuzz is sufficient.
  # #1e1e2e: Base of Catppuccin Mocha
in
{
  options = {
    customOptions.pathOfThemedBgrtPngFile = pkgs.lib.mkOption {
      type = pkgs.lib.types.str;
      internal = false;
      visible = true;
      readOnly = false;
      description = "Path of Themed BGRT PNG File";
      default = "";
      example = "";
    };
  };

  config = {
    customOptions.pathOfThemedBgrtPngFile = "${themedBgrtPngFile}";
  };
}
