import QtQuick
import QtQuick.Controls

Button {
    id: control

    property color bgColor: "#222C3D"
    property int contentPadding: 20
    property int iconSize: 20
    property string iconSource: ""
    property string label: ""
    property color textColor: "#8EA8F6"
    property string tooltip: ""

    ToolTip.delay: 500
    ToolTip.text: tooltip
    ToolTip.visible: hovered && tooltip !== ""
    bottomPadding: 6
    flat: true
    hoverEnabled: true
    implicitHeight: 42
    leftPadding: 0
    palette.button: control.bgColor
    palette.buttonText: control.textColor
    rightPadding: 0
    topPadding: 6

    background: Rectangle {
        color: control.down ? Qt.darker(Qt.darker(control.bgColor, 1.2), 1.2) : control.hovered ? Qt.lighter(control.bgColor, 1.2) : Qt.darker(control.bgColor, 1.2)
        radius: control.height / 2
    }
    contentItem: Item {
        Row {
            anchors.left: parent.left
            anchors.leftMargin: control.contentPadding
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

            Image {
                anchors.verticalCenter: parent.verticalCenter
                fillMode: Image.PreserveAspectFit
                height: control.iconSize
                smooth: true
                source: control.iconSource
                sourceSize: Qt.size(control.iconSize, control.iconSize)
                visible: control.iconSource !== ""
                width: control.iconSize
            }
            Text {
                anchors.verticalCenter: parent.verticalCenter
                color: control.textColor
                elide: Text.ElideRight
                font.bold: true
                font.letterSpacing: 1
                font.pixelSize: 12
                text: control.label
                visible: control.label !== ""
                width: Math.min(implicitWidth, control.width - control.contentPadding * 2 - control.iconSize - 10)
            }
        }
    }
}
