#   Purpose:
#       Enable Hyprland and concatenate its Lua config files into a single configuration with shared lexical scope.
#   Consumes:
#       nix::builtins
#       nixpkgs::lib
#       ./variables.lua
#       ./startup.lua
#       ./rules.lua
#       ./bindings-media.lua
#       ./bindings-workspaces.lua
#       ./bindings-tiling.lua
#       ./bindings-terminal.lua
#       ./general.lua
#       ./monitors.lua
#   Exposes:
#       flake.homeModules.minerva -> flake-parts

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
