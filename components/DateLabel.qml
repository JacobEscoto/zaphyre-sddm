/*
 * Date component
 * Format: dddd MMMM d, yyyy
 */
import QtQuick

Rectangle {
    id: mainDate

    property color bgColor: "#99151A26"
    property string dateStr: ""
    property string fontFamily: "Rubik"
    property int padX: 32
    property int padY: 18
    property color textColor: "#CDD6F4"

    function getDate() {
        var date = new Date();
        dateStr = Qt.formatDate(date, "dddd, MMM dd");
    }

    color: mainDate.bgColor
    implicitHeight: textItem.implicitHeight + padY * 2
    implicitWidth: textItem.implicitWidth + padX * 2
    radius: 25

    Component.onCompleted: {
        getDate();
    }

    Text {
        id: textItem

        anchors.centerIn: parent
        color: mainDate.textColor
        font.family: mainDate.fontFamily
        font.pixelSize: 24
        font.weight: Font.Medium
        text: mainDate.dateStr
    }
}
