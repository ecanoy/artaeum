{...}: {
  flake.homeModules.obsidian = { pkgs, ... }: {
    nixpkgs.config.allowUnfreePackages = [ "obsidian" ];

    home.packages = [ pkgs.obsidian ];
  };
}
