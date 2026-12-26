# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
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

        require-sigs = true;

        trusted-users = [
          "@wheel"
        ];

        cores = 0; # 0 = All
        max-jobs = 1;

        keep-derivations = false;
        keep-outputs = false;
        keep-build-log = false;
        keep-failed = false;
        auto-optimise-store = true;
      };

      daemon.enable = true;
      daemonIOSchedClass = "best-effort";

      checkConfig = true;
      checkAllErrors = true;

      gc.automatic = !config.programs.nh.enable;
      optimise.automatic = false; # Will be Done Manually Instead

      firewall.enable = false;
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
