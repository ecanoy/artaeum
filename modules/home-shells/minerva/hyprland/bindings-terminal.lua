--  Purpose:
--      Bind the overlay terminal visibility toggle to SUPER + grave.
--  Consumes:
--      hyprland::hl
--      variables.lua::mainMod
--      quickshell::"qs"
--      "qs ipc"::terminal.toggle()
--  Exposes:
--      n/a

local terminalOverlay = "qs -c quickshell ipc call terminal ";

hl.bind(mainMod .. " + grave",
    hl.dsp.exec_cmd(terminalOverlay .. "toggle"));
