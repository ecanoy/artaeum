#   Purpose:
#       Enable and configure Kitty for Minerva
#   Consumes:
#       n/a
#   Exposes:
#       flake.homeModules.minerva -> flake-parts

{...}: {
  flake.homeModules.minerva = {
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
  };
}
