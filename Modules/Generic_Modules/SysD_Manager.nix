# By Abdullah As-Sadeed

{
  config,
  ...
}:
let
  sysdManagerFlake = builtins.getFlake "github:plrigaux/sysd-manager/main";
in
{
  _class = "nixos";

  config = {
    environment.systemPackages = [
      # sysdManagerFlake.packages.${config.nixpkgs.hostPlatform.system}.sysd-manager # FIXME: Build Failure
    ];
  };
}
