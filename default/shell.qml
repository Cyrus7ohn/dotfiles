import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 30
    color: "#1e1e2e"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12

        // Workspace indicators
        Repeater {
            model: Hyprland.workspaces

            Rectangle {
                required property HyprlandWorkspace modelData

                width: 24
                height: 24
                radius: 4
                color: Hyprland.focusedWorkspace === modelData ? "#89b4fa" : "#313244"

                Text {
                    anchors.centerIn: parent
                    text: modelData.id
                    color: Hyprland.focusedWorkspace === modelData ? "#1e1e2e" : "#cdd6f4"
                    font.pixelSize: 12
                    font.bold: true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch("workspace " + modelData.id)
                }
            }
        }

        // Active window title
        Text {
            Layout.leftMargin: 8
            text: Hyprland.focusedWindow ? Hyprland.focusedWindow.title : ""
            color: "#a6adc8"
            font.pixelSize: 13
            elide: Text.ElideRight
            Layout.maximumWidth: 400
        }

        Item { Layout.fillWidth: true }

        // Clock
        Text {
            id: clock
            color: "#cdd6f4"
            font.pixelSize: 13

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clock.text = Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm:ss")
            }

            Component.onCompleted: clock.text = Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm:ss")
        }
    }
}
