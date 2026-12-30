{ ... }: {
 
  # define flake part user module
  flake.modules.nixos.user = { ... }: {
    users.users.stephen = {
      isNormalUser = true;
      # initialPassword = "password";
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
