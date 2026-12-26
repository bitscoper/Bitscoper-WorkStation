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
      ];

      initrd.availableKernelModules = [
        "ehci_pci" # lsmod | grep ehci_pci
        "uas" # lsmod | grep uas
        "usb_storage" # lsmod | grep usb_storage
        "xhci_pci" # lsmod | grep xhci_pci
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
