//  Purpose:
//      Manage a Kitty terminal in the Wayland overlay layer.
//      Control its visibility and focus through Quickshell IPC.
//  Consumes:
//      Quickshell::Scope
//      Quickshell::Quickshell.env()
//      Quickshell.Io::Process
//      Quickshell.Io::IpcHandler
//      kitty::"kitten panel"
//      kitty::"kitten @"
//      $XDG_RUNTIME_DIR
//  Exposes:
//      Terminal -> qs
//      terminal.toggle() -> qs ipc

import Quickshell
import Quickshell.Io

Scope {
    id: root;

    property bool terminalVisible: false;

    readonly property string socket:
        "unix:" + Quickshell.env("XDG_RUNTIME_DIR") + "/minerva-terminal.sock";

    readonly property var panelCommand: [
        "kitten", "panel",
        "--app-id=overlay-terminal",
        "--edge=center",
        "--layer=overlay",
        "--focus-policy=exclusive",
        "--exclusive-zone=-1",
        "--listen-on=" + socket,

        "-o", "allow_remote_control=socket-only",
        "-o", "background_opacity=0.5",
        "-o", "dynamic_background_opacity=yes",

        "-o", "map ctrl+shift+up set_background_opacity -0.05",
        "-o", "map ctrl+shift+down set_background_opacity +0.05",

        "-o", "shell=bash --login",
    ];

    function visibilityCommand(action: string): var {
        return [
            "kitten", "@",
            "--to", socket,
            "resize-os-window",
            "--action=" + action,
        ];
    }

    function focusCommand(policy: string): var {
        return [
            "kitten", "@",
            "--to", socket,
            "resize-os-window",
            "--action=os-panel",
            "--incremental",
            "focus-policy=" + policy,
        ];
    }

    Process {
        id: acquireFocus;

        command: root.focusCommand("exclusive");
    }

    Process {
        id: releaseFocus;

        command: root.focusCommand("not-allowed");

        onExited: {
            hide.running = true;
        }
    }

    Process {
        id: hide;

        command: root.visibilityCommand("hide");

        onExited: (exitCode, exitStatus) => {
            if (exitCode === 0)
                root.terminalVisible = false;
        }
    }

    Process {
        id: show;

        command: root.visibilityCommand("show");

        onExited: (exitCode, exitStatus) => {
            if (exitCode === 0) {
                root.terminalVisible = true;
                acquireFocus.running = true;
            } else if (!kitty.running) {
                kitty.running = true;
            }
        }
    }

    Process {
        id: kitty;

        command: root.panelCommand;

        onStarted: {
            root.terminalVisible = true;
        }

        onExited: {
            root.terminalVisible = false;
        }
    }

    IpcHandler {
        target: "terminal";

        function toggle(): void {
            if (show.running || hide.running ||
                acquireFocus.running || releaseFocus.running)
                return;

            if (root.terminalVisible)
                releaseFocus.running = true;
            else
                show.running = true;
        }
    }
}
