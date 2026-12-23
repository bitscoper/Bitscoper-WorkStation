# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    security.tpm2 = {
      enable = true;

      applyUdevRules = config.services.udev.enable;

      pkcs11.enable = true;
      tctiEnvironment.enable = true;
    };

    networking.wireless.pkcs11.enable = true; # wpa_supplicant

    environment.systemPackages = with pkgs; [
      tpm2-tools
      tpm-trust
    ];

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "tss"
    ];
  };
}
