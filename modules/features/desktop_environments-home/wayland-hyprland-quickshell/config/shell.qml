import Quickshell               // basic import
import QtQuick                  // basic import

import Quickshell.Wayland       // for PanelWindow
import Quickshell.Hyprland      // Hyprland IPC access
import QtQuick.Layouts          // for RowLayout
import Quickshell.Io            // for stdout




ShellRoot {
    id: root;

    property color colBg: "#1a1b26";
    property color colFg: "#a9b1d6";
    property color colWpr: "#081020";
    property color colMuted: "#444b6a";
    property color colCyan: "#0db9d7";
    property color colWhite: "#ccccff";
    property color colYellow: "#e0af68";
    property string fontFamily: "JetBrainsMono Nerd Font";
    property int fontSize: 14;

    property int cpuUsage: 0;
    property var lastCpuIdle: 0;
    property var lastCpuTotal: 0;
    property int bat0: 0;
    property int bat1: 0;
    property int memUsage: 0;

    PanelWindow {


        Process {
            id: cpuProc;
            command: ["sh", "-c", "head -1 /proc/stat"];
            stdout: SplitParser {
                onRead: data => {
                    if (!data) return;
                    var p = data.trim().split(/\s+/);
                    var idle = parseInt(p[4]) + parseInt(p[5]);
                    var total = p.slice(1, 8).reduce((a, b) => a + parseInt(b), 0);
                    if (lastCpuTotal > 0) {
                        cpuUsage = Math.round(100 * (1 - (idle - lastCpuIdle) / (total - lastCpuTotal)));
                    }
                    lastCpuTotal = total;
                    lastCpuIdle = idle;
                }
            }
            Component.onCompleted: running = true;
        }

        Process {
            id: bat0Proc;
            command: ["cat", "/sys/class/power_supply/BAT0/capacity"];
            stdout: SplitParser {
                onRead: data => {
                    if (!data) return;
                    bat0 = data;
                }
            }
        }

        Process {
            id: bat1Proc;
            command: ["cat", "/sys/class/power_supply/BAT1/capacity"];
            stdout: SplitParser {
                onRead: data => {
                    if (!data) return;
                    bat1 = data;
                }
            }
        }

        Process {
            id: memProc;
            command: ["sh", "-c", "free | grep Mem"];
            stdout: SplitParser {
                onRead: data => {
                    if (!data) return;
                    var parts = data.trim().split(/\s+/);
                    var total = parseInt(parts[1]) || 1;
                    var used = parseInt(parts[2]) || 0;
                    memUsage = Math.round(100 * used / total);
                }
            }
            Component.onCompleted: running = true;
        }


        Timer {
            interval: 2000; // msec
            running: true;
            repeat: true;
            onTriggered: {
                cpuProc.running = true;
                memProc.running = true;
                bat0Proc.running = true;
                bat1Proc.running = true;
            }
        }

        anchors.top: true;
        anchors.left: true;
        anchors.right: true;
        implicitHeight: 30;
        color: root.colBg;


        FileView {
            id: versionFile
            path: "/etc/artaeum-version"
            watchChanges:true
            printErrors: false
            onFileChanged: this.reload()
        }

        Text {
            anchors.centerIn: parent
            text: "Artaeum " + versionFile.text().trim()
            color: root.colCyan
            font {
                family: root.fontFamily
                pixelSize: root.fontSize
                bold: true
            }
        }


        RowLayout {
            anchors.fill: parent;
            anchors.margins: 8;

            Repeater {
                model: 10;
                
                Text {
                    property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1);
                    property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1);
                    text: index + 1;
                    color: isActive ? root.colCyan : (ws ? root.colWhite : root.colMuted);
                    font { family: root.fontFamily; pixelSize: root.fontSize; bold: true; }

                    MouseArea {
                        anchors.fill: parent;
                        onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + (index + 1) + " })" );
                    }
                }
            }

            Item { Layout.fillWidth: true }

            Text {
                text: "CPU: " + cpuUsage + "%";
                color: root.colYellow;
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
            }

            Text {
                text: "MEM: " + memUsage + "%";
                color: root.colYellow;
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
            }
            
            Text {
                text: "BAT0: " + bat0 + "%";
                color: root.colYellow;
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
            }
     
            Text {
                text: "BAT1: " + bat1 + "%";
                color: root.colYellow;
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
            }
        }
    }

    PanelWindow {
        WlrLayershell.layer: WlrLayer.Background;
        exclusionMode: ExclusionMode.Ignore;

        anchors {
            top: true;
            bottom: true;
            left: true;
            right: true;
        }

        color: root.colWpr;
        mask: Region {}

//      Image {
//          anchors.fill: parent
//          source: "wallpaper.jpg"
//          fillMode: Image.PreserveAspectCrop
//      }
    }
}
