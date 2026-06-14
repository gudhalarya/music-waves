import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import qs.services
import Quickshell.Io
import "../../../colors" as ColorsModule
import qs.components

Item {
    id: root

    implicitHeight: 48
    property int maxWidth: 500

    property var media: Media
    visible: media.activePlayer !== null

    implicitWidth: Math.min(pill.implicitWidth, maxWidth)

    Rectangle {
        id: pill
        anchors.fill: parent

        radius: height / 2
        height: 42
        color: ColorsModule.Colors.surface_container_highest
        border.color: ColorsModule.Colors.primary
        border.width: 1

        clip: true

        implicitWidth: row.implicitWidth + 20

        RowLayout {
            id: row

            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
                leftMargin: 10
                rightMargin: 10
            }

            spacing: 8
            z: 1

            Item {
                Layout.fillWidth: true
                Layout.preferredWidth: root.maxWidth - 20
                Layout.preferredHeight: mediaText.height
                clip: true

                Row {
                    id: marqueeRow
                    spacing: 50
                    Repeater {
                        model: 2
                        delegate: Row {
                            spacing: 12
                            Image {
                                source: media.artUrl ? media.artUrl : ""
                                width: 32
                                height: 32
                                fillMode: Image.PreserveAspectCrop
                                visible: media.artUrl !== ""
                                Rectangle {
                                    anchors.fill: parent
                                    color: "transparent"
                                    border.color: ColorsModule.Colors.outline_variant
                                    border.width: 1
                                    radius: 4
                                }
                            }
                            Text {
                                id: mediaText
                                text: media.artist
                                    ? media.title + " — " + media.artist
                                    : media.title

                                color: ColorsModule.Colors.on_surface
                                font.pixelSize: 17
                                font.bold: true
                                verticalAlignment: Text.AlignVCenter
                                height: 32
                            }
                        }
                    }

                    SequentialAnimation {
                        id: marqueeAnimation
                        running: mouseArea.containsMouse
                        loops: Animation.Infinite

                        PauseAnimation { duration: 2000 }

                        NumberAnimation {
                            target: marqueeRow
                            property: "x"
                            from: 0
                            to: -(mediaText.implicitWidth + marqueeRow.spacing)
                            duration: (mediaText.implicitWidth + marqueeRow.spacing) * 20
                            easing.type: Easing.Linear
                        }

                        PropertyAction {
                            target: marqueeRow
                            property: "x"
                            value: 0
                        }
                    }

                    // Reset position when mouse leaves
                    Behavior on x {
                        enabled: !mouseArea.containsMouse
                        NumberAnimation {
                            duration: 300
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }

        MouseArea {
            id: mouseArea
            onClicked: toggleProc.running = true
            onExited: marqueeRow.x = 0  // Reset position when mouse leaves
            anchors.fill: parent
            z: 2
            hoverEnabled: true
        }
    }

    Process {
        id: toggleProc
        command: ["qs", "ipc", "call", "mediaPanel", "toggle"]
    }
}