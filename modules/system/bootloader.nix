{ ... }: {
  flake.modules.nixos.bootloader = { pkgs, ... }: {
    boot = {
      loader = {
        timeout = 2;
        efi = {
          canTouchEfiVariables = true;
        };
        # Enable grub
        grub = {
          efiSupport = true;
          device = "nodev";
        };
      };

      kernelPackages = pkgs.linuxPackages_latest;
      initrd.luks.devices."luks-a85419f7-8809-4330-9adf-494ce69e04e3".device = "/dev/disk/by-uuid/a85419f7-8809-4330-9adf-494ce69e04e3";
    };
  };
}
