import Quickshell
import Quickshell.Io

Scope {
    id: root;

    readonly property string socket:
        "unix:" + Quickshell.env("XDG_RUNTIME_DIR") + "/minerva-terminal.sock";

    readonly property var panelCommand: [
        "kitten", "panel",
        "--app-id=overlay-terminal",
        "--single-instance",
        "--instance-group=overlay-terminal",
        "--toggle-visibility",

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

        "bash", "--login",
    ];

    IpcHandler {
        target: "terminal";

        function toggle(): void {
            Quickshell.execDetached(root.panelCommand);
        }
    }
}
