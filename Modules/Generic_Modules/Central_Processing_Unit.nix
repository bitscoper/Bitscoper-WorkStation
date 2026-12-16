# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot = {
      extraModulePackages = with config.boot.kernelPackages; [
        cpupower
      ];

      kernelModules = [
        "coretemp"
      ];

      kernelParams = [
        "mitigations=auto"
      ];
    };

    security = {
      allowSimultaneousMultithreading = true;
      forcePageTableIsolation = true;
    };

    powerManagement.cpuFreqGovernor = "performance";

    nix.daemonCPUSchedPolicy = "batch";

    environment.systemPackages = with pkgs; [
      spectre-meltdown-checker # sudo spectre-meltdown-checker
    ];
  };
}
