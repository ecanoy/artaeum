{ pkgs, homeModules, ... }: {
  home-manager.users.ethan = {
    imports = with homeModules; [
      # Desktop Environment
      minerva

      # Shell Utilities
      qman
      codex
      bootiso
      gum
      tmux
      nix-inspect
      vim
      yazi

      # GUI Programs
      firefox
    ];

    home = {
      username = "ethan";
      homeDirectory = "/home/ethan";
      stateVersion = "25.05";
      sessionVariables = {
        EDITOR = "vim";
        VISUAL = "vim";
      };

      # TODO: Make modules for these
      packages = with pkgs; [
        curl
        jq
        jless
        typst
        zathura
        lazygit
        fetch
      ];
    };

    programs.git = {
      enable = true;
      settings.user.name = "Ethan Canoy";
      settings.user.email = "ethancanoy48@gmail.com";
    };

    programs.bash.shellAliases.nrs = "sudo nixos-rebuild switch --flake ~/.artaeum#inspiron-15-7000";
  };
}
