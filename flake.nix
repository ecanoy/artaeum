{
  outputs = inputs:


    let
      # Configuration settings applicable to the entire Artaeum fleet, regardless of host.
      version = "0.0.3";
      revision = inputs.self.shortRev or "dirty";

      artaeum = {
        nix.settings = {
          abort-on-warn = true;
          allow-dirty = false;
        };

        system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
        system.nixos.tags = [ "Artaeum-${version}-${revision}" ];
        environment.etc."artaeum-version".text = "${version}-${revision}\n";

        programs.bash.interactiveShellInit = ''
          artaeum() {
            local revision
            revision=$(nixos-version --configuration-revision 2>/dev/null) || revision=unknown
            echo "Artaeum $(< /etc/artaeum-version)"
            echo "Flake Revision: $revision"
          }
        '';
      };

      flake = inputs.flake-parts.lib.mkFlake { inherit inputs; } {
        imports = [ (inputs.import-tree ./modules) ];
      };

    in

    flake // {
      nixosConfigurations = builtins.mapAttrs
        (_: host: host.extendModules {
          modules = [ artaeum ];
        })
        flake.nixosConfigurations;
    };






  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # flake-parts and import-tree are required for the dendritic pattern
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # Extra optional inputs for this example flake
    home-manager.url = "github:nix-community/home-manager";
    nix-inspect.url = "github:bluskript/nix-inspect";
  };
}
