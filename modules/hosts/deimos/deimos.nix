{ self, inputs, ... }: {
  flake.nixosConfigurations.deimos = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      deimosConfiguration
      desktop
    ];
  };
}
