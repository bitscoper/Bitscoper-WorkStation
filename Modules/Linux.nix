# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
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

      kexec.enable = true;
    };

    hardware.firmware = with pkgs; [
      linux-firmware
    ];

    security.lockKernelModules = false;

    systemd.tmpfiles.rules = [
      "L+ /lib/modules/ - - - - /run/current-system/kernel-modules/lib/modules/"
    ];

    environment.systemPackages =
      with pkgs;
      [
        kernel-hardening-checker
        kernelshark
        kexec-tools
        kmod
      ]
      ++ config.boot.extraModulePackages;
  };
}
