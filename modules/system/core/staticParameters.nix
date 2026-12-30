{ self, ... }: {
  # This is a metamodule of parameters that are not expected to change over different hosts
  flake.modules.nixos.core = { ... }: let
    modules = with self.modules.nixos; [
      user
      bootloader
      # imports
    ];
  in {
    imports = modules;
  };
}
