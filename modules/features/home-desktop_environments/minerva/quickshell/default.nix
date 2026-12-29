{...}: {
  flake.homeModules.minerva = {
    programs.quickshell = {
      enable = true;
      systemd.enable = true;
      configs.quickshell = ./.;
      activeConfig = "quickshell";
    };
  };
}
