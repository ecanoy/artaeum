import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs


RowLayout {
    Repeater {
        model: 10;

        Text {
            required property int index;
            readonly property int workspaceId: index + 1;
            readonly property var ws:
                Hyprland.workspaces.values.find(
                    w => w.id === workspaceId
                );
            readonly property bool isActive:
                Hyprland.focusedWorkspace?.id === workspaceId;
            
            text: workspaceId;

            color: isActive
                ? Theme.cyan
                : (ws ? Theme.white : Theme.muted)

            font {
                family: Theme.fontFamily;
                pixelSize: Theme.fontSize;
                bold: true;
            }

            MouseArea {
                anchors.fill: parent;

                onClicked: Hyprland
                    .dispatch( "hl.dsp.focus({ workspace = " + workspaceId + "})" );
            }
        }
    }
}
