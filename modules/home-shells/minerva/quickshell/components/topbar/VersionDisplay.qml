//  Purpose:
//      Display the current Artaeum version.
//  Consumes:
//      QtQuick::Text
//      qs::Theme
//      qs.services::Version
//  Exposes:
//      VersionDisplay -> qs

import QtQuick
import qs
import qs.services


Text {
    text: "Artaeum " + Version.value;
    color: Theme.cyan;

    font {
        family: Theme.fontFamily;
        pixelSize: Theme.fontSize;
        bold: true;
    }
}
