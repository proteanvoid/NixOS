{ inputs, ... }: {
  flake.modules.nixos.rofi = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      rofi
    ];
  };
}
