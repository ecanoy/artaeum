{...}: {
  flake.homeModules.minerva = {pkgs, ...}: {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";
      extraConfig = builtins.readFile ./config/hyprland.lua;
    };

    programs.quickshell = {
      enable = true;
      systemd.enable = true;
      configs.quickshell = ./config;
      activeConfig = "quickshell";
    };

    fonts.fontconfig = {
      enable = true;
      defaultFonts.monospace = [ "DejaVu Sans Mono" ];
    };

    home.packages = with pkgs; [
      dejavu_fonts
      nerd-fonts.jetbrains-mono
    ];

    programs.kitty = {
      enable = true;
      settings = {
        background_opacity = 0.0;
        window_padding_width = 0;
        confirm_os_window_close = 0;
      };
      font = {
        name = "JetBrainsMono Nerd Font Mono";
        size = 10;
      };
    };

    # Start hyprland from the shell immediately on login
    programs.bash = {
      enable = true;
      profileExtra = ''
        if [[ "$(tty)" == /dev/tty1 ]] && command -v start-hyprland >/dev/null; then
          start-hyprland
        fi
      '';
    };
  };
}
