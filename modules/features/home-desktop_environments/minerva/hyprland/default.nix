{...}: {
  flake.homeModules.minerva = { lib, ... }: {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";
      extraConfig = lib.concatMapStringsSep "\n"
        builtins.readFile
        [
          ./variables.lua
          ./startup.lua
          ./rules.lua
          ./bindings-media.lua
          ./bindings-workspaces.lua
          ./bindings-tiling.lua
          ./bindings-terminal.lua
          ./general.lua
          ./monitors.lua
        ];
    };
  };
}
