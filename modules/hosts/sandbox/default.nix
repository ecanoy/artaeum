# These are the settings used to define the configuraition as a container.
# It also declares the basic settings I expect have in any of my containers.


# Note that the outer function is evaluated by flake-parts for evaluation into one function to pass into the flake.


# This container inherits the hostName from the flake and declares the basic flakes functionality, nothing more.

{ inputs, config, lib, hostName, ... }: {
  flake.nixosConfigurations.sandbox =   # this is the name of the configuration (how the flake is referenced)
    inputs.nixpkgs.lib.nixosSystem {
      modules = [ 
        config.flake.nixosModules.artaeum
        config.flake.nixosModules.home-manager
        config.flake.nixosModules.global-root
        config.flake.nixosModules.sqlite

        {
          boot.isContainer = true;
          virtualisation.vmVariant.boot.isContainer = lib.mkForce false;  
          # evaluates to false if built as vm to override boot.isContainer

          networking.hostName = "sandbox";
          nixpkgs.hostPlatform = "x86_64-linux";
          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];
          system.stateVersion = "25.05";
        }
      ];
    };
}
