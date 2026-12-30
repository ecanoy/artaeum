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
