# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot = {
      kernelModules = [
        "usbhid" # lsmod | grep usbhid
        "xhci_pci" # lsmod | grep xhci_pci
      ];

      initrd.availableKernelModules = [
        "uas" # lsmod | grep uas
        "usb_storage" # lsmod | grep usb_storage
      ];
    };

    programs.usbtop.enable = true;

    environment.systemPackages = with pkgs; [
      usb-reset
      usblog
      usbutils
      usbview
    ];
  };
}
