# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.config.permittedInsecurePackages = pkgs.lib.optionals config.nixpkgs.config.allowUnfree [
      "ventoy-1.1.18"
    ];

    environment.systemPackages = pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
      with pkgs;
      [
        (ventoy-full.override {
          withCryptsetup = true;
          withExt4 = true;
          withNtfs = true;
          withXfs = true;
        })
      ]
    );
  };
}
