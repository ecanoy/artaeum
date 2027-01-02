//  Purpose:
//      Provides a background service that retrieves the current memory usage every two seconds.
//  Consumes:
//      Quickshell::Singleton
//      Quickshell.Io::Process
//      Quickshell.Io::SplitParser
//      QtQuick::Timer
//      bash::"sh"
//      procps::"free"
//      gnugrep::"grep"
//  Exposes:
//      Memory.usage -> qs

pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick


Singleton {
    id: root

    property int usage: 0

    Process {
        id: proc;
        command: ["sh", "-c", "free | grep Mem"];
        running: true;

        stdout: SplitParser {
            onRead: data => {
                if (!data) return;

                const parts = data
                    .trim()
                    .split(/\s+/);
                const total = Number(parts[1]);
                const used = Number(parts[2]);

                if (total > 0)
                    root.usage = Math.round(100 * used / total);
            }
        }
    }

    Timer {
        interval: 2000;
        running: true;
        repeat: true;
        onTriggered: proc.running = true;
    }
}
