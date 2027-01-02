//  Purpose:
//      Provides a background service that retrieves the current cpu usage every two seconds.
//  Consumes:
//      Quickshell::Singleton
//      Quickshell.Io::Process
//      Quickshell.Io::SplitParser
//      QtQuick::Timer
//      bash::"sh"
//      coreutils::"head"
//      "/proc/stat"
//  Exposes:
//      Cpu.usage -> qs

pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick


Singleton {
    id: root;

    property int usage: 0;
    property var lastIdle: 0;
    property var lastTotal: 0;

    Process {
        id: proc;
        command: ["sh", "-c", "head -1 /proc/stat"];
        running: true

        stdout: SplitParser {
            onRead: data => {
                if (!data) return;
                
                const p = data.trim().split(/\s+/);
                const idle = parseInt(p[4]) + parseInt(p[5]);
                const total = p.slice(1, 9)
                    .reduce((a, b) => a + parseInt(b), 0);

                const elapsed = total - root.lastTotal;
                    
                if (root.lastTotal > 0 && elapsed > 0) {
                    root.usage = Math.round(
                        100 * (1 - (idle - root.lastIdle) / elapsed)
                    );
                }

                root.lastTotal = total;
                root.lastIdle = idle;
            }
        }
    }

    Timer {
        interval: 2000; // msec
        running: true;
        repeat: true;
        onTriggered: {
            proc.running = true;
        }
    }
}
