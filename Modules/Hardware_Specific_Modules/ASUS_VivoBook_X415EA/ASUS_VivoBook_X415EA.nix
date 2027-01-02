# By Abdullah As-Sadeed

# ASUS VivoBook X415EA 1.0 Featuring the eFSA80SC 80x80 Press Fingerprint Sensor (Sensor ID 14 / 0x0E), Requiring 270 Degree Left Rotation (3), Interfaced as ELAN7001 via SPI Alongside the 04F3:3128 I2C Touchpad

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  options = {
    customOptions.hardwareSpecificConfiguration = {
      generationOfIntelCpu = pkgs.lib.mkOption {
        type = pkgs.lib.types.int;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Generation of Intel CPU";
        default = 11;
        example = 11;
      };

      screen = {
        width = pkgs.lib.mkOption {
          type = pkgs.lib.types.int;
          internal = false;
          visible = true;
          readOnly = false;
          description = "Width of Screen";
          default = 1920;
          example = 1920;
        };

        height = pkgs.lib.mkOption {
          type = pkgs.lib.types.int;
          internal = false;
          visible = true;
          readOnly = false;
          description = "Height of Screen";
          default = 1080;
          example = 1080;
        };
      };
    };
  };

  config = {
    customOptions.hardwareSpecificConfiguration = {
      generationOfIntelCpu = 11;

      screen = {
        width = 1920;
        height = 1080;
      };
    };

    nixpkgs.hostPlatform.system = "x86_64-linux";

    boot = {
      kernelModules = [
        "asus-nb-wmi" # lsmod | grep asus_nb_wmi
        "i8042" # lsmod | grep i8042
        "i915" # lsmod | grep i915
        "kvm-intel" # lsmod | grep kvm_intel
        "rtsx_usb_sdmmc" # lsmod | grep rtsx_usb_sdmmc
        "spi_pxa2xx_platform" # lsmod | grep spi_pxa2xx_platform
        "spidev" # lsmod | grep spidev
      ];

      initrd.availableKernelModules = [
        "vmd" # lsmod | grep vmd
      ];

      blacklistedKernelModules = [
        "efifb"
        "simplefb"
      ];

      extraModprobeConfig = ''
        options kvm_intel emulate_invalid_guest_state=0
        options kvm_intel nested=1
        options snd-hda-intel model=alc256-asus-aio
        options spidev bufsiz=32768
      '';

      kernelParams = [
        "initcall_blacklist=simpledrm_platform_driver_init"
        "intel_iommu=on"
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
          intel-compute-runtime
          intel-media-driver
          vpl-gpu-rt
        ];

        extraPackages32 = with pkgs.pkgsi686Linux; [
          intel-media-driver
        ];
      };
    };

    systemd.services.bind-elan7001-spi-fingerprint-sensor = {
      description = "Bind ELAN7001 SPI Fingerprint Sensor";

      wantedBy = [
        "multi-user.target"
      ];
      after = [
        "systemd-modules-load.service"
      ];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;

        ExecStart = "/bin/sh -c 'if [ -d /sys/bus/spi/devices/spi-ELAN7001:00 ]; then echo spidev > /sys/bus/spi/devices/spi-ELAN7001:00/driver_override && echo spi-ELAN7001:00 > /sys/bus/spi/drivers/spidev/bind; fi'";
      };
    };

    services = {
      thermald = {
        enable = true;
        package = pkgs.thermald;

        ignoreCpuidCheck = false;

        debug = config.environment.enableDebugInfo;
      };

      fprintd.tod.enable = false;
    };

    environment = {
      shellAliases = {
        maximize_fan_speed = "echo 0 | sudo tee /sys/devices/platform/asus-nb-wmi/hwmon/hwmon*/pwm1_enable > /dev/null";
        automate_fan_speed_to_performance = "echo 1 | sudo tee /sys/devices/platform/asus-nb-wmi/throttle_thermal_policy > /dev/null && echo 2 | sudo tee /sys/devices/platform/asus-nb-wmi/hwmon/hwmon*/pwm1_enable > /dev/null";

        unbind_internal_keyboard = "echo -n i8042 | sudo tee /sys/bus/platform/drivers/i8042/unbind > /dev/null";
        bind_internal_keyboard = "echo -n i8042 | sudo tee /sys/bus/platform/drivers/i8042/bind > /dev/null";

        set_internal_keyboard_backlight_to_low = "brightnessctl --device='asus::kbd_backlight' set 1";
        set_internal_keyboard_backlight_to_medium = "brightnessctl --device='asus::kbd_backlight' set 2";
        set_internal_keyboard_backlight_to_high = "brightnessctl --device='asus::kbd_backlight' set 3";
        off_internal_keyboard_backlight = "brightnessctl --device='asus::kbd_backlight' set 0";
      };

      systemPackages = with pkgs; [
        intel-gpu-tools
      ];
    };
  };
}
