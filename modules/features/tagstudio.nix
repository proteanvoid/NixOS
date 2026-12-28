# { inputs, ... }: {
# as of 12_28_26, getting PyDepRuntimeErrors
  # flake.modules.nixos.tagstudio = { pkgs, ...}: {
    # environment.systemPackages = [
      #inputs.tagstudio.packages.${pkgs.stdenv.hostPlatform.system}.tagstudio
    # ];
  # };
# }
