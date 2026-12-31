{ inputs, ... }: {
  flake.modules.nixos.emacs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      emacs
    ];
  };
}
