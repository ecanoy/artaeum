import Quickshell
import Quickshell.Wayland
import QtQuick
import qs


PanelWindow {
    WlrLayershell.layer: WlrLayer.Background;
    exclusionMode: ExclusionMode.Ignore;

    anchors {
        top: true;
        bottom: true;
        left: true;
        right: true;
    }

    color: Theme.wallpaper;
    mask: Region {}
}
