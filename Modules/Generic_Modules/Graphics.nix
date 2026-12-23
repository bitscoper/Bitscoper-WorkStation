# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    environment.systemPackages =
      with pkgs;
      [
        clinfo
        drm_info
        gpu-viewer
        libva-utils
        mesa-demos
        vulkan-tools
      ]
      ++ config.hardware.graphics.extraPackages
      ++ config.hardware.graphics.extraPackages32;

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "render"
      "video"
    ];
  };
}
