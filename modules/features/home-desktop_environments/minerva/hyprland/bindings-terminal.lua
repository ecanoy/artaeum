local terminalOverlay = "qs -c quickshell ipc call terminal ";

hl.bind(mainMod .. " + grave",
    hl.dsp.exec_cmd(terminalOverlay .. "open"));

hl.bind(mainMod .. " + SHIFT + grave",
    hl.dsp.exec_cmd(terminalOverlay .. "hide"));
