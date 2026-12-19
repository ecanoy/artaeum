{ ... }: {
  flake.nixosModules.system-man-pages = {pkgs, ...}: {
    environment.systemPackages = [
      (pkgs.writeTextDir "share/man/man7/dendritic-basic.7" (builtins.readFile ./dendritic-basic.7))
    ];
  };
}
