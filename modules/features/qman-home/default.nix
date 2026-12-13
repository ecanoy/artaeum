{ ... }: {
  flake.homeModules.qman = {pkgs, ...}: {
    programs.man.generateCaches = true;  # required by qman, user-wide man page index
    home.packages = [
      pkgs.qman
    ];
  };
}
