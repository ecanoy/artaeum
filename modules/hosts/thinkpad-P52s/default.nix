{inputs, config, ...}: {
  flake.nixosConfigurations.thinkpad-P52s =
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs.homeModules = config.flake.homeModules;
      
      modules = [
        config.flake.nixosModules.global-ethan
        config.flake.nixosModules.home-manager
        config.flake.nixosModules.wifi
        config.flake.nixosModules.bluetooth
        config.flake.nixosModules.printing
        config.flake.nixosModules.network-drive
        config.flake.nixosModules.swap-caps-esc
        
        {
          imports = [
            ./_hardware.nix
            ./_user-ethan.nix
          ];

          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = true;
          services.getty.autologinUser = "ethan";
          boot.enableContainers = true;
          time.timeZone = "America/New_York";
          networking.hostName = "thinkpad-P52s";
          system.stateVersion = "25.05";
          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];

          # Necessary to test desktop environments in a VM
          hardware.graphics.enable = true;
        }
      ];

  };
}
