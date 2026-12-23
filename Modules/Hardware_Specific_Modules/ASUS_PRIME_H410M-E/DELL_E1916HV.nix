# By Abdullah As-Sadeed

# DELL E1916HV

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions.hardwareSpecificConfiguration.screen = {
      width = pkgs.lib.mkOption {
        type = pkgs.lib.types.int;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Width of Screen";
        default = 1366;
        example = 1366;
      };

      height = pkgs.lib.mkOption {
        type = pkgs.lib.types.int;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Height of Screen";
        default = 768;
        example = 768;
      };
    };
  };

  config = {
    customOptions.hardwareSpecificConfiguration.screen = {
      width = 1366;
      height = 768;
    };
  };
}
