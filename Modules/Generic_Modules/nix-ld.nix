# By Abdullah As-Sadeed

{
  config,
  options,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.nix-ld = {
      enable = true;
      package = pkgs.nix-ld;

      libraries =
        options.programs.nix-ld.libraries.default
        ++ (with pkgs; [
          llvmPackages.stdenv.cc.cc.lib
          stdenv.cc.cc.lib
        ]);
    };

    environment = {
      stub-ld.enable = true;

      systemPackages =
        with pkgs;
        [
          steam-run-free
        ]
        ++ config.programs.nix-ld.libraries;
    };
  };
}
