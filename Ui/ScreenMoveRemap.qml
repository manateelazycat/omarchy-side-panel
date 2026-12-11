import QtQuick

// Wayland layer-shell surfaces cannot change outputs while mapped.
// Briefly unmap and remap on the next turn when the window moves screens.
Item {
    id: root
    required property var window
    property bool remapping: false
    property var trackedScreen: window ? window.screen : null

    visible: false
    width: 0
    height: 0

    Connections {
        target: root.window
        function onScreenChanged() {
            const nextScreen = root.window ? root.window.screen : null
            if (root.trackedScreen && nextScreen && nextScreen !== root.trackedScreen) {
                root.remapping = true
                Qt.callLater(function() { root.remapping = false })
            }
            root.trackedScreen = nextScreen
        }
    }
}
