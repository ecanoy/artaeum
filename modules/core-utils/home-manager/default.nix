{ inputs, lib, ... }: {
  config.flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager

      # inputs.home-manager selects the input declared in the flake
      # nixosModules.home-manager selects the exported NixOS integration module
    ];
  };

  options.flake.homeModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = {};
  };
}
