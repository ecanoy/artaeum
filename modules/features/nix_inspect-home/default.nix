{inputs, ...}: {
  flake.homeModules.nix-inspect = { pkgs, ... }: {
    home.packages = [
      inputs.nix-inspect.packages.${pkgs.stdenv.hostPlatform.system}.default 
    ];
  };
}
