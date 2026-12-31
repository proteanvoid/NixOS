{...}: {
  # Define flake part nixosModule "networking"
  flake.modules.nixos.networking = {...}: {
    # Normal nix code
    networking = {
      # Enable networkManager
      networkmanager = {
        enable = true;
        # Disable router dns
        dns = "none";
      };
      # cloudflare nameservers
      nameservers = [
        "1.1.1.1"
        "8.8.8.8"
      ];
      # disable firewall
      firewall.enable = true;
      # open ports for deskflow
      firewall.allowedTCPPorts = [ 24800 ];
      firewall.allowedUDPPorts = [ 24800 ];
    };

    # Disable "wait-online" target, makes connecting to network
    # async on boot
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
