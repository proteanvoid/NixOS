{ inputs, ... }: {
  flake.modules.nixos.librewolf = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      librewolf
    ];
  };
}
