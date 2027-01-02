--  Purpose:
--      Declare the default resolution, positioning, and scaling behavior for connected monitors
--  Consumes:
--      hyprland::hl
--  Exposes:
--      n/a

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
});
