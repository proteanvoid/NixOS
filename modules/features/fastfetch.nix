{ inputs, ... }: {
  flake.modules.nixos.fastfetch = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fastfetch
    ];
  };
}
