#   Purpose:
#       Declare the fonts available and default fonts in Minerva.
#   Consumes:
#       nixpkgs::pkgs
#   Exposes:
#       flake.homeModules.minerva -> flake-parts

{...}: {
  flake.homeModules.minerva = { pkgs, ... }: {
    fonts.fontconfig = {
      enable = true;
      defaultFonts.monospace = [ "DejaVu Sans Mono" ];
    };

    home.packages = with pkgs; [
      dejavu_fonts
      nerd-fonts.jetbrains-mono
    ];
  };
}
