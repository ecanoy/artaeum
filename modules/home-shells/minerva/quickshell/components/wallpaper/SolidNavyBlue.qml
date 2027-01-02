//  Purpose:
//      Declares a solid navy blue PanelWindow for use as a background.
//  Consumes:
//      Quickshell::PanelWindow
//      Quickshell::ExclusionMode
//      Quickshell::Region
//      Quickshell.Wayland::WlrLayer
//      Quickshell.Wayland::WlrLayershell
//      qs::Theme
//  Exposes:
//      SolidNavyBlue -> qs

import Quickshell
import Quickshell.Wayland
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
