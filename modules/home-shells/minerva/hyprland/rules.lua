--  Purpose
--      Declare window rules governing maximization, focus, positioning, and floating behavior.
--  Consumes:
--      hyprland::hl
--  Exposes:
--      n/a

local suppressMaximizeRule = hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
});

hl.window_rule({
    name = "fix-wayland-drugs",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },

    no_focus = true,
});

hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
});
