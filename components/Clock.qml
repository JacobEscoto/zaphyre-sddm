import QtQuick

Item {
    id: clock

    property string backgroundSource: ""
    property string fontFamily: "Rubik"
    property color timeColor: "#CDD6F4"
    property string timeStr: ""

    function updateTime() {
        var date = new Date();
        var hours = date.getHours();
        var mins = date.getMinutes();

        var is24hr = (typeof config !== "undefined" && config.use24HourClock === "true");

        // If 24-hour is not true, transform to 12-hour format
        if (!is24hr) {
            hours = hours % 12;
            if (hours === 0) {
                hours = 12;
            }
        }

        var hrStr = hours < 10 ? "0" + hours : "" + hours;
        var minStr = mins < 10 ? "0" + mins : "" + mins;

        clock.timeStr = hrStr + minStr;
    }

    implicitHeight: timeRow.implicitHeight
    implicitWidth: timeRow.implicitWidth

    Component.onCompleted: {
        updateTime();
    }

    Row {
        id: timeRow

        anchors.centerIn: parent
        spacing: 10

        Column {
            spacing: -70

            Text {
                antialiasing: true
                color: clock.timeColor
                font.family: clock.fontFamily
                font.pixelSize: 200
                font.weight: Font.Bold
                horizontalAlignment: Text.AlignHCenter
                text: clock.timeStr.substring(0, 2)
                width: 130
            }
            Text {
                antialiasing: true
                color: clock.timeColor
                font.family: clock.fontFamily
                font.pixelSize: 200
                font.weight: Font.Bold
                horizontalAlignment: Text.AlignHCenter
                text: clock.timeStr.slice(-2)
                width: 130
            }
        }
    }
    Timer {
        interval: 1000
        repeat: true
        running: true

        onTriggered: updateTime()
    }
}
