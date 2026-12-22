import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

import "components"

Rectangle {
    id: root

    readonly property color accentColor: themeColor("accentColor", "#4169E1")
    readonly property color bgColor: themeColor("backgroundColor", "#00001A")
    readonly property color btnPrimaryBgColor: themeColor("btnPrimaryBgColor", "#2C3E6B")
    readonly property color btnSecondaryBgColor: themeColor("btnSecondaryBgColor", "#222C3D")
    readonly property color cardBgColor: themeColor("cardBgColor", "#99151A26")
    readonly property color inputBgColor: themeColor("inputBgColor", "#990F121B")
    readonly property color inputBorderActiveColor: themeColor("inputBorderActiveColor", "#5C82F2")
    readonly property color inputBorderColor: themeColor("inputBorderColor", "#2A3958")
    readonly property color placeholderColor: themeColor("placeholderColor", "#4A5B82")
    readonly property string rubikBoldFont: rubikBold.name !== "" ? rubikBold.name : "Roboto, Inter, sans-serif"
    readonly property string rubikMediumFont: rubikMedium.name !== "" ? rubikMedium.name : "Roboto, Inter, sans-serif"
    readonly property string rubikRegularFont: rubikRegular.name !== "" ? rubikRegular.name : "Roboto, Inter, sans-serif"
    readonly property color txtPrimaryColor: themeColor("textPrimaryColor", "#CDD6F4")
    readonly property color txtSecondaryColor: themeColor("textSecondaryColor", "#FFFFFF")
    readonly property color txtTertiaryColor: themeColor("textTertiaryColor", "#8EA8F6")
    readonly property color warnColor: themeColor("warnColor", "#E0AF68")

    function themeColor(key, fallback) {
        var value = (typeof config !== "undefined" && config !== null) ? config[key] : undefined;

        if (value === undefined || value === null || String(value).trim() === "") {
            return fallback;
        }

        var str = String(value).trim();
        if (!/^#([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$/.test(str)) {
            return fallback;
        }
        return str;
    }

    color: root.bgColor
    height: 1080
    width: 1920

    //Fonts (Rubik)
    FontLoader {
        id: rubikRegular

        source: "assets/fonts/Rubik/Rubik-Regular.ttf"
    }
    FontLoader {
        id: rubikMedium

        source: "assets/fonts/Rubik/Rubik-Medium.ttf"
    }
    FontLoader {
        id: rubikBold

        source: "assets/fonts/Rubik/Rubik-Bold.ttf"
    }
    Image {
        id: backgroundImage

        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        smooth: true
        source: config.background
        visible: false
    }
    FastBlur {
        anchors.fill: backgroundImage
        radius: 64
        source: backgroundImage
        transparentBorder: false
    }

    // Clock + Login Form, centrados en la pantalla
    RowLayout {
        id: centerContainer

        anchors.centerIn: parent
        spacing: 80

        // Clock + Date
        Column {
            id: leftContainer

            Layout.alignment: Qt.AlignVCenter
            spacing: 24

            Clock {
                id: mainClock

                anchors.horizontalCenter: parent.horizontalCenter
                backgroundSource: config.background
                fontFamily: root.rubikBoldFont
                timeColor: root.txtPrimaryColor
            }
            DateLabel {
                id: mainDate

                anchors.horizontalCenter: parent.horizontalCenter
                bgColor: root.cardBgColor
                fontFamily: root.rubikMediumFont
                textColor: root.txtPrimaryColor
            }
        }

        // Settings + Login Form
        Column {
            id: middleContainer

            Layout.alignment: Qt.AlignVCenter
            spacing: 18

            Text {
                id: settingsLabel

                color: root.txtPrimaryColor
                font.family: root.rubikMediumFont
                font.pixelSize: 16
                font.weight: Font.Medium
                opacity: 0.85
                text: "SETTINGS"
            }
            ToolBox {
                id: toolBox

                btnBgColor: root.btnSecondaryBgColor
                cardBgColor: root.cardBgColor
                textColor: root.txtTertiaryColor
            }
            LoginForm {
                id: loginForm

                accentColor: root.accentColor
                btnPrimaryBgColor: root.btnPrimaryBgColor
                btnSecondaryBgColor: root.btnSecondaryBgColor
                cardBgColor: root.cardBgColor
                inputBgColor: root.inputBgColor
                inputBorderActiveColor: root.inputBorderActiveColor
                inputBorderColor: root.inputBorderColor
                placeholderColor: root.placeholderColor
                textPrimaryColor: root.txtSecondaryColor
                textSecondaryColor: root.txtTertiaryColor
                warningColor: root.warnColor
            }
        }
    }

    Battery {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 32
        textColor: root.txtPrimaryColor
        fillColor: root.txtTertiaryColor
        warnColor: root.warnColor
        fontFamily: root.rubikMediumFont
        batPath: "/sys/class/power_supply/BAT1/"
    }
}
