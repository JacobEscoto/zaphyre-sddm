import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
  id: toolBox

  property color cardBgColor: "#99151A26"
  property color btnBgColor: "#222C3D"
  property color textColor: "#8EA8F6"
  property bool devMode: true

  implicitWidth: 380
  implicitHeight: grid.implicitHeight + 40
  color: toolBox.cardBgColor
  radius: 20

  readonly property bool hasKeyboard: typeof keyboard !== "undefined" && keyboard !== null
  readonly property string layoutName: {
    if (!hasKeyboard || !keyboard.layouts || keyboard.layouts.length === 0)
      return "";
    var layout = keyboard.layouts[keyboard.currentLayout];
    return layout ? String(layout.shortName).toUpperCase() : "";
  }

  function nextLayout() {
    if (!hasKeyboard || keyboard.layouts.length < 2) {
      return;
    }
    keyboard.currentLayout = (keyboard.currentLayout + 1) % keyboard.layouts.length;
  }

  GridLayout {
    id: grid
    anchors.fill: parent
    anchors.margins: 20
    columns: 2
    rowSpacing: 10
    columnSpacing: 10

    IconButton {
      Layout.fillWidth: true
      Layout.preferredHeight: 60
      iconSource: Qt.resolvedUrl("../assets/icons/power.svg")
      bgColor: toolBox.btnBgColor
      textColor: toolBox.textColor
      label: "SHUT DOWN"
      visible: typeof sddm === "undefined" || sddm.canPowerOff || toolBox.devMode
      onClicked: sddm.powerOff()
    }

    IconButton {
      Layout.fillWidth: true
      Layout.preferredHeight: 60
      iconSource: Qt.resolvedUrl("../assets/icons/reboot.svg")
      bgColor: toolBox.btnBgColor
      textColor: toolBox.textColor
      label: "REBOOT"
      visible: typeof sddm === "undefined" || sddm.canReboot || toolBox.devMode
      onClicked: sddm.reboot()
    }

    IconButton {
      Layout.fillWidth: true
      Layout.preferredHeight: 60
      iconSource: Qt.resolvedUrl("../assets/icons/moon.svg")
      bgColor: toolBox.btnBgColor
      textColor: toolBox.textColor
      label: "SUSPEND"
      visible: typeof sddm === "undefined" || sddm.canSuspend || toolBox.devMode
      onClicked: sddm.suspend()
    }

    IconButton {
      Layout.fillWidth: true
      Layout.preferredHeight: 60
      iconSource: Qt.resolvedUrl("../assets/icons/languages.svg")
      bgColor: toolBox.btnBgColor
      textColor: toolBox.textColor
      label: toolBox.layoutName !== "" ? toolBox.layoutName + " · KEYBOARD"  : "KEYBOARD"
      tooltip: "Keyboard language (current: " + toolBox.layoutName + ")"
      visible: (toolBox.hasKeyboard && keyboard.layouts.length > 1) || toolBox.devMode
      onClicked: toolBox.nextLayout()
    }
  }
}
