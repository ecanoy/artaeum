--  Purpose:
--      Declare the general configuration of Hyprland.
--  Consumes:
--      hyprland::hl
--  Exposes:
--      n/a

hl.config({
    general = {
        layout = "dwindle";
    },

    dwindle = {
        preserve_split = true;
    },
});
