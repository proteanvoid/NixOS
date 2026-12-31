{ inputs, ... }: {
  flake.modules.nixos.foot = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      foot
    ];
  };
}
