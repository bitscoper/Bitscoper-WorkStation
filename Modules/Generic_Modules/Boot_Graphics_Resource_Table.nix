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

        width=${pkgs.lib.toString config.customOptions.hardwareSpecificConfiguration.screen.width}
        height=${pkgs.lib.toString config.customOptions.hardwareSpecificConfiguration.screen.height}

        if magick BMP:${
          builtins.path {
            path = "/sys/firmware/acpi/bgrt/image";
            name = "bgrt.bmp";
          }
        } -fuzz 16% -transparent black -background "#1e1e2e" -resize "$width"x"$height"\> -gravity center -extent "$width"x"$height" "PNG:$out" 2>/dev/null; then
          exit 0
        fi

        magick -size "$width"x"$height" xc:"#1e1e2e" "PNG:$out"
      '';

  # It assumes that the background color of BGRT is black and that 16% fuzz is sufficient.
  # #1e1e2e: Base of Catppuccin Mocha
in
{
  _class = "nixos";

  options = {
    customOptions.pathOfThemedBgrtPngFile = pkgs.lib.mkOption {
      type = pkgs.lib.types.str;
      internal = false;
      visible = true;
      readOnly = false;
      description = "Path of Themed BGRT PNG File";
    };
  };

  config = {
    customOptions.pathOfThemedBgrtPngFile = "${themedBgrtPngFile}";
  };
}
