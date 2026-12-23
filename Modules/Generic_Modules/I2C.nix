# By Abdullah As-Sadeed

{
  config,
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

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "i2c"
    ];
  };
}
