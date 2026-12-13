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
  #       url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-26.11.tar.gz";
  #     })
  #     {
  #       config = config.nixpkgs.config;
  #     };
in
{
  _class = "nixos";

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

        require-sigs = true;
        trusted-substituters = config.nix.settings.substituters;

        cores = 0; # 0 = All
        max-jobs = 1;
      };

      gc.automatic = !config.programs.nh.enable;
      optimise.automatic = false; # Will be Done Manually Instead

      daemon.enable = true;
      daemonIOSchedClass = "best-effort";

      firewall.enable = false;

      checkConfig = true;
      checkAllErrors = true;
    };

    nixpkgs.config = {
      allowAliases = false;
      allowUnfree = true;
    };

    appstream.enable = true;

    programs.nh = {
      enable = true;
      package = pkgs.nh;

      clean.enable = false; # Will be Done Manually Instead
    };

    system = {
      copySystemConfiguration = true;

      switch.enable = true;
      tools = {
        nixos-build-vms.enable = true;
        nixos-enter.enable = true;
        nixos-generate-config.enable = true;
        nixos-install.enable = true;
        nixos-option.enable = true;
        nixos-rebuild.enable = true;
        nixos-version.enable = true;
      };

      stateVersion = "27.05"; # First: 24.05
    };

    environment = {
      homeBinInPath = true;
      localBinInPath = true;

      enableDebugInfo = false;

      pathsToLink = [
        "/share/applications"
      ];

      systemPackages = with pkgs; [
        fh
        flake-checker
        hydra-check
        nix-diff
        nix-forecast
        nix-health
        nix-info
        nix-prefetch
        nix-prefetch-git
        nix-prefetch-github
        nix-query-tree-viewer
        nixoscope
        nixpkgs-reviewFull
        nurl
        sbomnix
        vulnix
      ];

      shellAliases = {
        clean_optimise_upgrade = "sudo nh clean all && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";

        clean_repair_optimise_upgrade = "sudo nh clean all && sudo nix-store --verify --check-contents --repair && sudo nix-store --optimise && sudo nixos-rebuild switch --upgrade-all --refresh --install-bootloader";
      };
    };
  };
}
