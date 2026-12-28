{ inputs, ... }: {

  flake.modules.nixos.deimosHardware = { config, lib, pkgs, modulesPath, ... }:{
    imports =
      [ (modulesPath + "/installer/scan/not-detected.nix")
      ];

    boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" "sdhci_pci" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-intel" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/mapper/luks-40d9feec-e6f1-410e-9da6-7d396c59c915";
        fsType = "ext4";
      };

    boot.initrd.luks.devices."luks-40d9feec-e6f1-410e-9da6-7d396c59c915".device = "/dev/disk/by-uuid/40d9feec-e6f1-410e-9da6-7d396c59c915";

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/6301-F73B";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/mapper/luks-a85419f7-8809-4330-9adf-494ce69e04e3"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
