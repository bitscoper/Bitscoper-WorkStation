# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    nixpkgs.overlays = [
      (final: previous: {
        coreutils-full = previous.coreutils-full.override {
          aclSupport = true;
          withOpenssl = true;
        };
      })
    ];

    environment.systemPackages = with pkgs; [
      coreutils-full
      progress
    ];
  };
}
