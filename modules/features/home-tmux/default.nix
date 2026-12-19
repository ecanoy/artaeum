{...}: {
  flake.homeModules.tmux = { pkgs, ... }: {
    home.packages = [ pkgs.tmux ];
  };
}
