# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    hardware.i2c.enable = true;

    environment.systemPackages = with pkgs; [
      i2c-tools
    ];

    users.users.normal.extraGroups = [
      "i2c"
    ];
  };
}
