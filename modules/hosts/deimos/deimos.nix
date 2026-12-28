{ self, inputs, ... }: {
  flake.nixosConfigurations.deimos = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.modules.nixos.deimosConfiguration
      # inputs.self.modules.nixos.tagstudio
    ];
  };
}
