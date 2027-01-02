# By Abdullah As-Sadeed

{
  config,
  ...
}:
let
  sysdManagerFlake = builtins.getFlake "github:plrigaux/sysd-manager/v2.29.0"; # FIXME: Build Failure for main
in
{
  _class = "nixos";

  config = {
    environment.systemPackages = [
      sysdManagerFlake.packages.${config.nixpkgs.hostPlatform.system}.sysd-manager
    ];
  };
}
