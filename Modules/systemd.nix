# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    boot = {
      extraModulePackages = with config.boot.kernelPackages; [
        systemd
      ];

      kernelParams = [
        "rd.systemd.show_status=true"
      ];

      initrd.systemd = {
        package = config.systemd.package;
      };
    };

    systemd = {
      package = (
        pkgs.systemd.override {
          withAcl = true;
          withCryptsetup = true;
          withDocumentation = config.documentation.enable;
          withLogind = true;
          withOpenSSL = true;
          withPam = true;
          withPolkit = config.security.polkit.enable;
        }
      );

      settings = {
        Manager = {
          DefaultIOAccounting = true;
          DefaultIPAccounting = true;
        };
      };
    };
  };
}
