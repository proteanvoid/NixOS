{ inputs, ... }: {
  flake.modules.nixos.zotero = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      zotero
    ];
  };
}
