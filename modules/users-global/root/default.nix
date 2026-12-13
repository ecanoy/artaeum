{ config, ... }: {
  flake.nixosModules.global-root = {
    home-manager.users.root = {

      programs.bash.enable = true;
      programs.bash.shellAliases = {
        btw = "echo \"i use nixos btw\"";
      };
      home.stateVersion = "26.11";
    };
  };
}
