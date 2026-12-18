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
        lsgen = "sudo nix-env -p /nix/var/nix/profiles/system --list-generations";
        delgen = "sudo nix-env -p /nix/var/nix/profiles/system --delete-generations";
        clnix = "sudo nix-collect-garbage";
        #nrs = "sudo nixos-rebuild switch --flake";
        #nrb = "sudo nixos-rebuild switch --rollback";
        k = "kanban kanban.json";
      };
      shellInit = builtins.readFile ./scripts/swgen.sh;
    };

  };
}
