import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: toolBox

    property color btnBgColor: "#222C3D"
    property color cardBgColor: "#99151A26"
    property bool devMode: true
    readonly property bool hasKeyboard: typeof keyboard !== "undefined" && keyboard !== null
    readonly property string layoutName: {
        if (!hasKeyboard || !keyboard.layouts || keyboard.layouts.length === 0)
            return "";
        var layout = keyboard.layouts[keyboard.currentLayout];
        return layout ? String(layout.shortName).toUpperCase() : "";
    }
    property color textColor: "#8EA8F6"

    function nextLayout() {
        if (!hasKeyboard || keyboard.layouts.length < 2) {
            return;
        }
        keyboard.currentLayout = (keyboard.currentLayout + 1) % keyboard.layouts.length;
    }

    color: toolBox.cardBgColor
    implicitHeight: grid.implicitHeight + 40
    implicitWidth: 380
    radius: 20

    GridLayout {
        id: grid

        anchors.fill: parent
        anchors.margins: 20
        columnSpacing: 10
        columns: 2
        rowSpacing: 10

        IconButton {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            bgColor: toolBox.btnBgColor
            iconSource: Qt.resolvedUrl("../assets/icons/power.svg")
            label: "SHUT DOWN"
            textColor: toolBox.textColor
            visible: typeof sddm === "undefined" || sddm.canPowerOff || toolBox.devMode

            onClicked: sddm.powerOff()
        }
        IconButton {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            bgColor: toolBox.btnBgColor
            iconSource: Qt.resolvedUrl("../assets/icons/reboot.svg")
            label: "REBOOT"
            textColor: toolBox.textColor
            visible: typeof sddm === "undefined" || sddm.canReboot || toolBox.devMode

            onClicked: sddm.reboot()
        }
        IconButton {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            bgColor: toolBox.btnBgColor
            iconSource: Qt.resolvedUrl("../assets/icons/moon.svg")
            label: "SUSPEND"
            textColor: toolBox.textColor
            visible: typeof sddm === "undefined" || sddm.canSuspend || toolBox.devMode

            onClicked: sddm.suspend()
        }
        IconButton {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            bgColor: toolBox.btnBgColor
            iconSource: Qt.resolvedUrl("../assets/icons/languages.svg")
            label: toolBox.layoutName !== "" ? toolBox.layoutName + " · KEYBOARD" : "KEYBOARD"
            textColor: toolBox.textColor
            tooltip: "Keyboard language (current: " + toolBox.layoutName + ")"
            visible: (toolBox.hasKeyboard && keyboard.layouts.length > 1) || toolBox.devMode

            onClicked: toolBox.nextLayout()
        }
    }
}
