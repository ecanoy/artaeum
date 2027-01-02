//  Purpose:
//      Display specified system stats.
//  Consumes:
//      QtQuick::Text
//      QtQuick.Layouts::RowLayout
//      qs::Theme
//      qs.services::Cpu
//      qs.services::Memory
//      qs.services::Battery
//  Exposes:
//      SystemStats -> qs

import QtQuick
import QtQuick.Layouts
import qs
import qs.services


RowLayout {
    component Stat: Text {
        color: Theme.yellow;

        font {
            family: Theme.fontFamily;
            pixelSize: Theme.fontSize;
            bold: true;
        }
    }

    Stat {
        text: "CPU:" + Cpu.usage + "%";
    }

    Stat {
        text: "MEM:" + Memory.usage + "%";
    }

    Stat {
        text: "BAT0:" + Battery.bat0 + "%";
    }

    Stat {
        text: "BAT1:" + Battery.bat1 + "%";
    }
}
