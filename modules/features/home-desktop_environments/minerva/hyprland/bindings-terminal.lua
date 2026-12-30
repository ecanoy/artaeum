local terminalOverlay = "qs -c quickshell ipc call terminal ";

hl.bind(mainMod .. " + grave",
    hl.dsp.exec_cmd(terminalOverlay .. "toggle"));
