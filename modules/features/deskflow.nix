{ inputs, ... }: {
  flake.modules.nixos.deskflow = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      deskflow
    ];
  };
}
