# By Abdullah As-Sadeed

{
  config,
  ...
}:
let
  homeManagerFlake = builtins.getFlake "github:nix-community/home-manager/master";
in
{
  _class = "nixos";

  imports = [
    homeManagerFlake.nixosModules.home-manager
  ];

  config = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      backupFileExtension = "bak";

      sharedModules = [
        {
          _class = "homeManager";

          home = {
            enableNixpkgsReleaseCheck = true;

            shell = {
              enableShellIntegration = true;
              enableBashIntegration = true;
            };

            enableDebugInfo = config.environment.enableDebugInfo;

            stateVersion = config.system.stateVersion; # First: 24.05
          };
        }
      ];

      verbose = true;
    };
  };
}
