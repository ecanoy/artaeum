#   Purpose:
#       Declare the Quickshell installation and automatically start it as a systemd user service.
#   Consumes:
#       home-manager::config
#       "./."
#   Exposes:
#       flake.homeModules.minerva -> flake-parts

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
