# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions = {
      factorOfSize = pkgs.lib.mkOption {
        type = pkgs.lib.types.float;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Factor of Size";
        default = 8.0;
        example = 8.0;
      };

      factorOfTransitionDuration = pkgs.lib.mkOption {
        type = pkgs.lib.types.int;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Factor of Transition Duration in Milliseconds";
        default = 400;
        example = 400;
      };
    };
  };

  config = {
    customOptions = {
      factorOfSize = 8.0;
      factorOfTransitionDuration = 400;
    };
  };
}
