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
