import QtQuick

// Sampler - the actual view, without a background of its own: surface,
// material and border are painted by the host (in the A-Shell the notch,
// otherwise Fenster.qml). Contract: Werkstatt/Doku/Vertrag.md.
Item {
    id: root

    property bool active: false        // visible and allowed to take keys
    property bool eingebettet: false   // true = in a shell, false = its own window
    property string argument: ""       // e.g. a file passed on open
    readonly property string titel: "Sampler"   // window title
    signal closeRequested()

    onActiveChanged: if (active) forceActiveFocus()
    Keys.onEscapePressed: closeRequested()

    Kopf {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        titel: "Sampler"
        tasten: [["Esc", "close"]]
    }

    Schrift {
        anchors.centerIn: parent
        text: "All quiet for now"
        color: Stil.textMuted
        font.pixelSize: Stil.fs(15)
    }
}
