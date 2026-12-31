{ self, inputs, ... }: {

  flake.modules.nixos.deimosConfiguration = { pkgs, lib, ... }: {
    imports = with self.modules.nixos; [
        deimosHardware
        librewolf
        brave
        rofi
        fastfetch
        emacs
        deskflow
        foot
        # zotero
        # self.modules.nixos.tagstudio
      ];

      # Use the systemd-boot EFI boot loader.
    # boot.loader.systemd-boot.enable = true;
    # boot.loader.efi.canTouchEfiVariables = true;

    # Use latest kernel.
    # boot.kernelPackages = pkgs.linuxPackages_latest;

      # boot.initrd.luks.devices."luks-a85419f7-8809-4330-9adf-494ce69e04e3".device = "/dev/disk/by-uuid/a85419f7-8809-4330-9adf-494ce69e04e3";
      # networking.hostName = "deimos"; # Define your hostname.
      # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

      # Configure network proxy if necessary
      # networking.proxy.default = "http://user:password@proxy:port/";
      # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

      # Enable networking
      # networking.networkmanager.enable = true;

      # Set your time zone.
      time.timeZone = "America/New_York";

      # Select internationalisation properties.
      i18n.defaultLocale = "en_US.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Configure keymap in X11
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      # Enable KDE plasma-login manager and KDE
      services.displayManager.plasma-login-manager.enable = true;
      services.desktopManager.plasma6.enable = true;
      programs.mango.enable = true;

      # Define a user account. Don't forget to set a password with ‘passwd’.
      users.users."stephen" = {
        isNormalUser = true;
        description = "stephen";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [];
      };

      # Allow unfree packages
      nixpkgs.config.allowUnfree = true;

      # List packages installed in system profile.
      # You can use https://search.nixos.org/ to find more packages (and options).
      environment.systemPackages = with pkgs; [
        xdg-desktop-portal
        xdg-desktop-portal-wlr
        kdePackages.xdg-desktop-portal-kde
      ];


      # Exclude some kde packages
      environment.plasma6.excludePackages = with pkgs.kdePackages; [
        elisa
        gwenview
        kontact
        kate
        okular
        # konsole
        merkuro
        qrca
        kontact
        spectacle
      ];

      # Enable flakes
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
      system.stateVersion = "26.11"; # Did you read the comment?
  };
}
