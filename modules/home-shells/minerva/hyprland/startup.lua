--  Purpose:
--      Launch the fetch animation in the Wayland bottom layer upon Hyprland startup.
--  Consumes:
--      hyprland::hl
--      kitty::"kitten panel"
--      fetch::"fetch"
--  Exposes:
--      n/a

hl.on("hyprland.start", function()
    hl.exec_cmd("kitten panel --edge=center --layer=bottom -o background_opacity=0 --margin-top=30 fetch --infinite --shading-mode sextants --rotate-y --depth 1 --speed 1");
end);
