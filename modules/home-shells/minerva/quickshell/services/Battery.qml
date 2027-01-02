//  Purpose:
//      Provides a background service that retrieves the current battery capacity every two seconds.
//  Consumes:
//      Quickshell::Singleton
//      Quickshell.Io::Process
//      Quickshell.Io::SplitParser
//      QtQuick::Timer
//      coreutils::"cat"
//      "/sys/class/power_supply/BAT0/capacity"
//      "/sys/class/power_supply/BAT1/capacity"
//  Exposes:
//      Battery.bat0, Battery.bat1 -> qs

pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick


Singleton {
    id: root;

    property int bat0: 0;
    property int bat1: 0;

    Process {
        id: battery0;
        command: ["cat", "/sys/class/power_supply/BAT0/capacity"];
        running: true;

        stdout: SplitParser {
            onRead: data => root.bat0 = Number(data);
        }
    }

    Process {
        id: battery1;
        command: ["cat", "/sys/class/power_supply/BAT1/capacity"];
        running: true;

        stdout: SplitParser {
            onRead: data => root.bat1 = Number(data);
        }
    }

    Timer {
        interval: 2000;
        running: true;
        repeat: true;

        onTriggered: {
            battery0.running = true;
            battery1.running = true;
        }
    }
}
