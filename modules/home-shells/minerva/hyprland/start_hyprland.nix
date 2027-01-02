#   Purpose:
#       Automatically start Hyprland upon Bash login on tty1.
#   Consumes:
#       hyprland::"start-hyprland"
#       coreutils::"tty"
#   Exposes:
#       flake.homeModules.minerva -> flake-parts

{...}: {
  flake.homeModules.minerva = {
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
