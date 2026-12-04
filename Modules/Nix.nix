# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
let
  # stableNixPackages =
  #   import
  #     (fetchTarball {
  #       url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-26.05.tar.gz";
  #     })
  #     {
  #       config = config.nixpkgs.config;
  #     };
in
{
  config = {
    nix = {
      enable = true;
      package = pkgs.nix;

      channel.enable = true;

      settings = {
        experimental-features = [
          "flakes"
          "nix-command"
          "pipe-operators"
        ];

        sandbox = true;
        auto-optimise-store = true;

        trusted-users = [
          "root"
          "@wheel"
        ];

        # substituters = [ ];

        require-sigs = true;
        trusted-substituters = config.nix.settings.substituters;
        # trusted-public-keys = [ ];

        cores = 0; # 0 = All
        max-jobs = 1;
      };

      gc.automatic = !config.programs.nh.enable;
      optimise.automatic = false; # Will be Done Manually Instead

      daemon.enable = true;
      daemonCPUSchedPolicy = "batch";
      daemonIOSchedClass = "best-effort";

      firewall.enable = false;

      checkConfig = true;
      checkAllErrors = true;
    };

    nixpkgs.config = {
      allowAliases = false;
      allowUnfree = true;
    };

    environment.systemPackages = with pkgs; [
      fh
      flake-checker
      hydra-check
      nix-diff
      nix-forecast
      nix-health
      nix-info
      nix-query-tree-viewer
      nixpkgs-reviewFull
    ];
  };
}
