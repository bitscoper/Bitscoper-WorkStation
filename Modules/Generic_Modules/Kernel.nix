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
      kernel = {
        enable = true;

        sysctl = {
          "kernel.core_uses_pid" = 1;
          "kernel.ctrl-alt-del" = 0;
          "kernel.dmesg_restrict" = 1;
          "kernel.kptr_restrict" = 2;
          "kernel.perf_event_paranoid" = 3;
          "kernel.randomize_va_space" = 2;
          "kernel.sysrq" = 0;
          "kernel.unprivileged_bpf_disabled" = 1;
          "kernel.yama.ptrace_scope" = 2;
        };
      };

      kernelPackages = pkgs.linuxPackages_zen;

      kernelParams = [
        "transparent_hugepage=madvise"
      ];

      hardwareScan = true;

      initrd = {
        enable = true;

        kernelModules = config.boot.kernelModules;

        network.enable = false;
      };

      kexec.enable = false;
    };

    security = {
      lockKernelModules = false;
      enableWrappers = true;
    };

    systemd.tmpfiles.rules = [
      "L+ /lib/modules/ - - - - /run/current-system/kernel-modules/lib/modules/"
    ];

    hardware.block = {
      defaultScheduler = "none";
      defaultSchedulerRotational = "bfq";
      defaultSchedulerExclude = "loop[0-9]*";
    };

    networking.enableIPv6 = true;

    environment.systemPackages =
      with pkgs;
      [
        kernel-hardening-checker
        kernelshark
        kmod
      ]
      ++ config.boot.extraModulePackages;
  };
}
