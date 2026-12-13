{...}: {
  flake.homeModules.gum = { pkgs, ... }: {
    home.packages = [ pkgs.gum ];
  };
}
