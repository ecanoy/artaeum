{
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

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
