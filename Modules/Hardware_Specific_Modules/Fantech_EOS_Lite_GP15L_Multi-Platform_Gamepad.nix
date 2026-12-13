# By Abdullah As-Sadeed

# Fantech EOS Lite GP15L Multi-Platform Gamepad

{
  ...
}:
{
  _class = "nixos";

  config = {
    boot.kernelParams = [
      "usbcore.quirks=2563:028e:r"
    ];
  };
}
