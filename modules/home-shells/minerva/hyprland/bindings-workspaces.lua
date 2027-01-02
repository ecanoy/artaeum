--  Purpose:
--      Declare keybindings for switching between workspaces 1 thru 10
--      and moving windows between them.
--  Consumes:
--      hyprland::hl
--      variables.lua::mainMod
--  Exposes:
--      n/a

for i = 1, 10 do
    local key = i % 10;
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i}));
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i}));
end
