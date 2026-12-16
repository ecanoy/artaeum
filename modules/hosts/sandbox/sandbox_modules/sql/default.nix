{...}: {
  flake.nixosModules.sandbox = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      sqlite
      lazysql
    ];
  };
}
