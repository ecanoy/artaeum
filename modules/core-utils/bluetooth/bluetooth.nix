{...}: {
  flake.nixosModules.bluetooth = { pkgs, ... }: {
    hardware.bluetooth.enable = true;

    environment.systemPackages = [
      (pkgs.writeTextDir "share/man/man7/dendritic-bluetooth.7" (builtins.readFile ./dendritic-bluetooth.7))
    ];
  };
}
