//  Purpose:
//      Provide a centralized declaration of style for Minerva
//  Consumes:
//      Quickshell::Singleton
//      QtQuick::color
//  Exposes:
//      Theme.* to qs where * is the applicable property.

pragma Singleton

import Quickshell
import QtQuick


Singleton {
    readonly property color background: "#1a1b26";
    readonly property color foreground: "#a9b1d6";
    readonly property color wallpaper: "#081020";
    readonly property color muted: "#444b6a";
    readonly property color cyan: "#0db9d7";
    readonly property color white: "#ccccff";
    readonly property color yellow: "#e0af68";

    readonly property string fontFamily: "JetBrainsMono Nerd Font";
    readonly property int fontSize: 14;

    readonly property int barHeight: 30;
}
