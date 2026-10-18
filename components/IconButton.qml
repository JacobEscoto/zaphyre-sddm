import QtQuick
import QtQuick.Controls

Button {
  id: control

  property color bgColor: "#222C3D"
  property color textColor: "#8EA8F6"
  property string iconSource: ""
  property int iconSize: 20
  property string label: ""
  property string tooltip: ""

  hoverEnabled: true
  flat: true
  implicitHeight: 42
  leftPadding: 0
  rightPadding: 0
  topPadding: 6
  bottomPadding: 6

  palette.button: control.bgColor
  palette.buttonText: control.textColor

  ToolTip.visible: hovered && tooltip !== ""
  ToolTip.text: tooltip
  ToolTip.delay: 500

  background: Rectangle {
    radius: control.height / 2
    color: control.down ? Qt.darker(Qt.darker(control.bgColor, 1.2), 1.2)
          : control.hovered ? Qt.lighter(control.bgColor, 1.2)
          : Qt.darker(control.bgColor, 1.2)
  }

  property int contentPadding: 20

  contentItem: Item {
    Row {
      anchors.left: parent.left
      anchors.leftMargin: control.contentPadding
      anchors.verticalCenter: parent.verticalCenter
      spacing: 10

      Image {
        anchors.verticalCenter: parent.verticalCenter
        width: control.iconSize
        height: control.iconSize
        source: control.iconSource
        sourceSize: Qt.size(control.iconSize, control.iconSize)
        fillMode: Image.PreserveAspectFit
        smooth: true
        visible: control.iconSource !== ""
      }

      Text {
        anchors.verticalCenter: parent.verticalCenter
        visible: control.label !== ""
        text: control.label
        elide: Text.ElideRight
        width: Math.min(implicitWidth, control.width - control.contentPadding * 2 - control.iconSize  - 10)
        color: control.textColor
        font.pixelSize: 12
        font.bold: true
        font.letterSpacing: 1
      }
    }
  }
}
