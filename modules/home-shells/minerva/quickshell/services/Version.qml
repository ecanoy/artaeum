//  Purpose:
//      Provides a background service that retrieves the current Artaeum version every two seconds.
//  Consumes:
//      Quickshell::Singleton
//      Quickshell.Io::FileView
//      QtQuick::Timer
//      "/etc/artaeum-version"
//  Exposes:
//      Version.value -> qs

pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick


Singleton {
    readonly property string value: versionFile
        .text()
        .trim();

    FileView {
        id: versionFile;
        path: "/etc/artaeum-version";
        printErrors: false;
    }

    Timer {
        interval: 2000;
        running: true;
        repeat: true;
        onTriggered: versionFile
            .reload();
    }
}
