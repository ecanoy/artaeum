{...}: {
  flake.homeModules.bootiso = { pkgs, ... }: {
    home.packages = [ pkgs.bootiso ];
  };
}
