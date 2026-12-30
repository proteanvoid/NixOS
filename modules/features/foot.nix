{ moduleWithSystem, inputs, ... }: {
  flake.modules.nixos.foot = moduleWithSystem ({self', ... }: {
    environment.systemPackages = with self'.packages; [
      foot
    ];
  });
}
