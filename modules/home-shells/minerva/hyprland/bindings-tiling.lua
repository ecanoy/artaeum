--  Purpose:
--      Declare keybindings for window management, application launching, and session termination.
--  Consumes:
--      hyprland::hl
--      variables.lua::mainMod
--      variables.lua::terminal
--      variables.lua::browser
--  Exposes:
--      n/a

hl.bind(mainMod .. " + Delete", hl.dsp.window.close());
hl.bind(mainMod .. " + M", hl.dsp.exit());
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal));
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser));

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }));
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }));
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }));
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }));

hl.bind(mainMod .. " + I", hl.dsp.layout("togglesplit"));
