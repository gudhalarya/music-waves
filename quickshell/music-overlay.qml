import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import qs.components

ShellRoot {
    id: root
    
    property bool overlayVisible: true

    IpcHandler {
        target: "musicOverlay"
        function toggle(): void {
            root.overlayVisible = !root.overlayVisible
        }

        function changeHeight(delta: int): void {
            visTop.implicitHeight = Math.max(10, visTop.implicitHeight + delta)
            visBottom.implicitHeight = Math.max(10, visBottom.implicitHeight + delta)
        }
    }

    // Top Visualizer
    Visualizer {
        id: visTop
        anchorBottom: false
        visible: root.overlayVisible
        implicitHeight: 60
    }

    // Bottom Visualizer
    Visualizer {
        id: visBottom
        anchorBottom: true
        visible: root.overlayVisible
        implicitHeight: 60
    }
}
