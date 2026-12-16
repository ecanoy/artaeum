{...}: {
  flake.nixosModules.sqlite = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      sqlite
      lazysql
    ];
  };
}
