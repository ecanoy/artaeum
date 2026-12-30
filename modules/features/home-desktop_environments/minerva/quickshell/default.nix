{...}: {
  flake.homeModules.minerva = { config, ... }: {
    systemd.user.sessionVariables = config.home.sessionVariables;

    programs.quickshell = {
      enable = true;
      systemd.enable = true;
      configs.quickshell = ./.;
      activeConfig = "quickshell";
    };
  };
}
