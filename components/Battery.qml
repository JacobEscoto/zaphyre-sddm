import QtQuick
import Qt5Compat.GraphicalEffects

Item {
    id: battery
    visible: level >= 0
    width: 32
    height: 32

    property string batPath: "/sys/class/power_supply/BAT0/"
    property int level: -1
    property string status: ""
    readonly property bool charging: status === "Charging"
    readonly property bool low: level <= 20

    property color textColor: "#CDD6F4"
    property color fillColor: "#4169E1"
    property color warnColor: "#E0AF68"
    property color bgColor: "#00001A"
    property string fontFamily: "Rubik"

    readonly property string iconBase: "../assets/icons/"
    readonly property string iconSource: charging ? iconBase + "battery-charging.svg" : level > 70 ? iconBase + "battery-full.svg" : level > 30 ? iconBase + "battery-medium.svg" : iconBase + "battery-low.svg"

    function readFile(name) {
        var xhr = new XMLHttpRequest();
        xhr.open("GET", "file://" + batPath + name, false);
        xhr.send();
        return xhr.responseText.trim();
    }

    function update() {
        var cap = parseInt(readFile("capacity"));
        level = isNaN(cap) ? -1 : cap;
        status = readFile("status");
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: battery.update()
    }

    Image {
        id: icon
        anchors.fill: parent
        source: battery.iconSource
        sourceSize.width: 80
        sourceSize.height: 80
        smooth: true
        visible: false
    }

    ColorOverlay {
        anchors.fill: icon
        source: icon
        color: battery.low ? battery.warnColor : battery.fillColor
    }

    Text {
        x: battery.width * 10 / 24 - width / 2
        y: battery.height * 12 / 24 - height / 2
        text: battery.level + "%"
        color: battery.textColor
        font.pixelSize: 12
        font.weight: Font.Light
        font.family: battery.fontFamily
        style: Text.Raised
        visible: false
        styleColor: battery.bgColor
    }
}
