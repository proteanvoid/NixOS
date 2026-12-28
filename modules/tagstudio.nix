{ inputs, ... }: {
  flake.modules.nixos.tagstudio = { pkgs, ...}: {
    environment.systemPackages = [
      inputs.tagstudio.packages.${pkgs.stdenv.hostPlatform.system}.tagstudio
    ];
    dontCheckRuntimeDeps = true;
  };
}
