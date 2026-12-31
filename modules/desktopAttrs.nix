{ moduleWithSystem, self, ... }: {

  # brings together common components for all desktop environments
  flake.modules.nixos.desktop = moduleWithSystem ({ pkgs, ... }: let
    modules = with self.modules.nixos; [
      core
      networking
    ];
  in {
    imports= modules;

    # add fetching utilities for every desktop
    environment.systemPackages = with pkgs; [
      git
      curl
      wget
    ];
  });
}
