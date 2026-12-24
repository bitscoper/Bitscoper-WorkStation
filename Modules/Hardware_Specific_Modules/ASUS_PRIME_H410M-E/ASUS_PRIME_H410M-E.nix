# By Abdullah As-Sadeed

# ASUS PRIME H410M-E with Intel Core i5-10400

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.hostPlatform.system = "x86_64-linux";

    boot = {
      kernelModules = [
        "i915" # lsmod | grep i915
        "kvm-intel" # lsmod | grep kvm_intel
        "nct6775" # lsmod | grep nct6775
      ];

      blacklistedKernelModules = [
        "efifb"
        "simplefb"
      ];

      extraModprobeConfig = ''
        options kvm_intel emulate_invalid_guest_state=0
        options kvm_intel nested=1
      '';

      kernelParams = [
        "initcall_blacklist=simpledrm_platform_driver_init"
        "intel_iommu=on"
        "snd_hda_intel.power_save_controller=N"
        "snd_hda_intel.power_save=0"
      ];
    };

    hardware = {
      cpu = {
        intel = {
          updateMicrocode = true;
          microcodePackage = pkgs.microcode-intel;
        };
      };

      graphics = {
        extraPackages = with pkgs; [
          # intel-media-sdk # BUG: Marked as Vulnerable
          intel-compute-runtime-legacy1
          intel-media-driver
        ];

        extraPackages32 = with pkgs.pkgsi686Linux; [
          intel-media-driver
        ];
      };
    };

    systemd.services.set-intel-uhd-graphics-630-to-maximum-frequency = {
      description = "Set Intel UHD Graphics 630 to Maximum Frequency";

      wantedBy = [
        "multi-user.target"
      ];
      after = [
        "systemd-udev-settle.service"
      ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };

      script = ''
        for card in /sys/class/drm/card*; do
          if [ -e "$card/gt_max_freq_mhz" ] && [ -e "$card/gt_min_freq_mhz" ]; then
            cat "$card/gt_max_freq_mhz" > "$card/gt_min_freq_mhz"
          fi
        done
      '';
    };

    services.thermald = {
      enable = true;
      package = pkgs.thermald;

      ignoreCpuidCheck = false;

      debug = config.environment.enableDebugInfo;
    };

    environment = {
      shellAliases = {
        maximize_fan_speed = "echo 0 | sudo tee /sys/devices/platform/nct6775.*/hwmon/hwmon*/pwm{1,2}_enable > /dev/null";
        automate_fan_speed = "echo 5 | sudo tee /sys/devices/platform/nct6775.*/hwmon/hwmon*/pwm{1,2}_enable > /dev/null";
      };

      variables = {
        LIBVA_DRIVER_NAME = "iHD";
      };

      systemPackages = with pkgs; [
        intel-gpu-tools
      ];
    };
  };
}
