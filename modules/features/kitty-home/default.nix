{...}: {
  flake.homeModules.kitty = { pkgs, ... }: {
    home.packages = [ pkgs.kitty ];
  };
}
