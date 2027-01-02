//  Purpose:
//      Configures a top status bar.
//  Consumes:
//      Quickshell::PanelWindow
//      Quickshell.Wayland::WlrLayer
//      Quickshell.Wayland::WlrLayershell
//      QtQuick::Item
//      QtQuick.Layouts::Layout
//      QtQuick.Layouts::RowLayout
//      qs::Theme
//      "."::VersionDisplay
//      "."::Workspaces
//      "."::SystemStats
//  Exposes:
//      Topbar -> qs

import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs


PanelWindow {
    WlrLayershell.layer: WlrLayer.Top;

    anchors {
        top: true;
        left: true;
        right: true;
    }

    implicitHeight: Theme.barHeight;
    color: Theme.background;

    VersionDisplay {
        anchors.centerIn: parent;
    }

    RowLayout {
        anchors.fill: parent;
        anchors.margins: 8;

        Workspaces {}

        Item {
            Layout.fillWidth: true;
        }

        SystemStats {}
    }
}
