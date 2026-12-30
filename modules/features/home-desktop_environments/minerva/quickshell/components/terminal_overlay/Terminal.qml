import Quickshell
import Quickshell.Io

Scope {
    id: root;

    property bool opened: false;

    readonly property var command: [
        "kitten", "panel",
        "--edge=center",
        "--layer=overlay",
        "--focus-policy=exclusive",
        "--exclusive-zone=-1",
        "--single-instance",
        "--instance-group=minerva-terminal",
        "--toggle-visibility",

        "-o", "background_opacity=0.5",
        "-o", "dynamic_background_opacity=yes",

        "-o", "map ctrl+shift+up set_background_opacity +0.05",
        "-o", "map ctrl+shift+down set_background_opacity -0.05",
        "-o", "map ctrl+shift+escape launch --type=background qs -c quickshell ipc call terminal hide"
    ];

    Process {
        id: kitty;

        command: root.command;
        onExited: root.opened = false;
    }

    IpcHandler {
        target: "terminal";

        function open(): void {
            if (root.opened)
                return

            if (kitty.running)
                Quickshell.execDetached(root.command);
            else
                kitty.running = true;

            root.opened = true;
        }

        function hide(): void {
            if (!root.opened)
                return

            if (kitty.running)
                Quickshell.execDetached(root.command);

            root.opened = false;
        }
    }
}
