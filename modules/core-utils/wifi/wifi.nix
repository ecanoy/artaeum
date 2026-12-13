{...}: {
  flake.nixosModules.wifi = { pkgs, ... }: {
    networking = {
      wireless.enable = true;
      wireless.userControlled = true;
      wireless.allowAuxiliaryImperativeNetworks = true;
    };

    environment.systemPackages = [
      (pkgs.writeTextDir "share/man/man7/dendritic-wifi.7" (builtins.readFile ./dendritic-wifi.7))
    ];
  };
}
