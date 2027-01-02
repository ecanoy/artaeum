{ config, ... }: {
  flake.nixosModules.global-ethan = {
    
    users.users.ethan = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      initialPassword = "123";
    };

    programs.bash = {
      enable = true;
      shellAliases = {
        delgen = "sudo nix-env -p /nix/var/nix/profiles/system --delete-generations";
        clnix = "sudo nix-collect-garbage";
        k = "kanban kanban.json";
      };
      interactiveShellInit = builtins.concatStringsSep "\n" (map builtins.readFile [
        ./scripts/swgen.sh
        ./scripts/lsgen.sh
        ./scripts/launch.sh
      ]);
    };
  };
}
