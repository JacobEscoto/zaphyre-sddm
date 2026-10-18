import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: container

    property color accentColor: "#4169E1"
    property color btnPrimaryBgColor: "#2c3e6b"
    property color btnSecondaryBgColor: "#222c3d"
    property color cardBgColor: "#99151a26"
    property color inputBgColor: "#990f121b"
    property color inputBorderActiveColor: "#5c82f2"
    property color inputBorderColor: "#2a3958"
    property bool isLoggingIn: false
    property color placeholderColor: "#4A5B82"
    property int sessionIndex: 0
    property var sessionNames: []
    property color textPrimaryColor: "#ffffff"
    property color textSecondaryColor: "#8ea8f6"
    property int userIndex: 0
    property color warningColor: "#E0AF68"

    function cleanName(name) {
        if (!name)
            return "";
        var s = name.toString();
        if (s.endsWith("/"))
            s = s.substring(0, s.length - 1);
        if (s.indexOf("/") !== -1)
            s = s.substring(s.lastIndexOf("/") + 1);
        if (s.indexOf(".desktop") !== -1)
            s = s.substring(0, s.indexOf(".desktop"));
        s = s.replace(/[-_]/g, ' ');
        return s.charAt(0).toUpperCase() + s.slice(1);
    }
    function doLogin() {
        if (isLoggingIn)
            return;

        var user = "";
        if (typeof userModel !== "undefined" && userModel.count > 0) {
            var idx = container.userIndex;
            if (idx < 0 || idx >= userModel.count)
                idx = 0;

            var edit = userModel.data(userModel.index(idx, 0), Qt.EditRole);
            var nameRole = userModel.data(userModel.index(idx, 0), Qt.UserRole + 1);
            var display = userModel.data(userModel.index(idx, 0), Qt.DisplayRole);

            user = edit ? edit.toString() : (nameRole ? nameRole.toString() : (display ? display.toString() : ""));
        }

        if (!user || user === "" || user === "User") {
            user = typeof sddm !== "undefined" ? sddm.lastUser : "";
        }

        if (!user && typeof userModel !== "undefined" && userModel.count > 0) {
            var firstEdit = userModel.data(userModel.index(0, 0), Qt.EditRole);
            user = firstEdit ? firstEdit.toString() : "";
        }

        if (!user)
            return;

        container.isLoggingIn = true;
        var pass = passwordField.text;

        if (typeof sddm !== "undefined") {
            sddm.login(user.trim(), pass, container.sessionIndex);
        }
        loginTimeout.start();
    }
    function getCurrentUserName() {
        if (typeof userModel !== "undefined" && userModel.count > 0) {
            var idx = container.userIndex;
            var modelIdx = userModel.index(idx, 0);
            var display = userModel.data(modelIdx, Qt.DisplayRole);
            var edit = userModel.data(modelIdx, Qt.EditRole);
            var nr = userModel.data(modelIdx, Qt.UserRole + 1);
            var realName = userModel.data(modelIdx, Qt.UserRole + 2);
            var finalName = display ? display.toString() : (realName ? realName.toString() : (nr ? nr.toString() : (edit ? edit.toString() : "User")));
            return cleanName(finalName);
        }
        return cleanName(typeof sddm !== "undefined" && sddm.lastUser ? sddm.lastUser : "USER");
    }
    function sessionName(i) {
        var n = container.sessionNames[i];
        return (n && String(n).trim() !== "") ? String(n).trim() : "Session";
    }

    implicitHeight: 220
    implicitWidth: 380

    Component.onCompleted: {
        if (typeof userModel !== "undefined" && userModel.lastIndex >= 0)
            userIndex = userModel.lastIndex;
        if (typeof sessionModel !== "undefined" && sessionModel.lastIndex >= 0)
            sessionIndex = sessionModel.lastIndex;
    }

    // Saves the real name of each session
    Repeater {
        model: (typeof sessionModel !== "undefined") ? sessionModel : null

        delegate: Item {
            visible: false

            Component.onCompleted: {
                var arr = container.sessionNames.slice();
                arr[index] = model.name;
                container.sessionNames = arr;
            }
        }
    }
    Timer {
        id: loginTimeout

        interval: 5000

        onTriggered: container.isLoggingIn = false
    }
    Connections {
        function onLoginFailed() {
            container.isLoggingIn = false;
            loginTimeout.stop();
            passwordField.text = "";
            passwordField.forceActiveFocus();
        }
        function onLoginSucceeded() {
            loginTimeout.stop();
        }

        target: typeof sddm !== "undefined" ? sddm : null
    }

    // Login form: main card
    Rectangle {
        id: mainCard

        anchors.fill: parent
        color: container.cardBgColor
        radius: 20

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 14

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Image {
                    source: Qt.resolvedUrl("../assets/icons/user.svg")
                }

                // Username in upper case
                Text {
                    color: container.textSecondaryColor
                    font.bold: true
                    font.letterSpacing: 1.2
                    font.pixelSize: 11
                    text: container.getCurrentUserName().toUpperCase()
                }
                Item {
                    Layout.fillWidth: true
                }
            }

            // Password field with pill style
            TextField {
                id: passwordField

                Layout.fillWidth: true
                Layout.preferredHeight: 46
                color: container.textPrimaryColor
                echoMode: TextInput.Password
                enabled: !container.isLoggingIn
                focus: true
                font.pixelSize: 18
                horizontalAlignment: Text.AlignHCenter
                placeholderText: "• • • • • •"
                placeholderTextColor: container.placeholderColor

                background: Rectangle {
                    border.color: passwordField.activeFocus ? container.inputBorderActiveColor : container.inputBorderColor
                    border.width: passwordField.activeFocus ? 2 : 1
                    color: container.inputBgColor
                    radius: passwordField.height / 2
                }

                onAccepted: container.doLogin()
            }

            // Indicator for Caps Lock / Num Lock
            Item {
                id: lockIndicator

                readonly property bool capsOn: typeof keyboard !== "undefined" && keyboard.capsLock === true
                readonly property bool numOn: typeof keyboard !== "undefined" && keyboard.numLock === true

                Layout.fillWidth: true
                Layout.preferredHeight: 12

                Text {
                    anchors.centerIn: parent
                    color: container.warningColor
                    font.bold: true
                    font.letterSpacing: 1
                    font.pixelSize: 10
                    text: (lockIndicator.capsOn && lockIndicator.numOn) ? "CAPS LOCK  ·  NUM LOCK ACTIVATED" : (lockIndicator.capsOn ? "CAPS LOCK ACTIVATED" : "NUM LOCK ACTIVATED")
                    visible: lockIndicator.capsOn || lockIndicator.numOn
                }
            }
            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Button {
                    id: anotherUserButton

                    Layout.fillWidth: true
                    Layout.preferredHeight: 42
                    visible: typeof userModel !== "undefined" && userModel.count > 1

                    background: Rectangle {
                        color: anotherUserButton.pressed ? Qt.darker(container.btnSecondaryBgColor, 1.2) : container.btnSecondaryBgColor
                        radius: anotherUserButton.height / 2
                    }
                    contentItem: Text {
                        color: container.textSecondaryColor
                        font.bold: true
                        font.letterSpacing: 1
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignHCenter
                        text: "ANOTHER USER"
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: userPopup.open()
                }

                // Session selector (dropdown)
                Button {
                    id: sessionButton

                    Layout.preferredHeight: 42
                    Layout.preferredWidth: 96
                    visible: typeof sessionModel !== "undefined" && sessionModel.count > 1

                    background: Rectangle {
                        color: sessionButton.pressed ? Qt.darker(container.btnSecondaryBgColor, 1.2) : container.btnSecondaryBgColor
                        radius: sessionButton.height / 2
                    }
                    contentItem: Text {
                        color: container.textSecondaryColor
                        elide: Text.ElideRight
                        font.bold: true
                        font.letterSpacing: 1
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignHCenter
                        text: container.sessionName(container.sessionIndex).toUpperCase()
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: sessionPopup.open()
                }
                Button {
                    id: unlockButton

                    Layout.fillWidth: true
                    Layout.preferredHeight: 42

                    background: Rectangle {
                        color: container.isLoggingIn ? container.btnSecondaryBgColor : (unlockButton.pressed ? Qt.darker(container.btnPrimaryBgColor, 1.2) : container.btnPrimaryBgColor)
                        radius: unlockButton.height / 2
                    }
                    contentItem: Text {
                        color: container.textPrimaryColor
                        font.bold: true
                        font.letterSpacing: 1
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignHCenter
                        text: container.isLoggingIn ? "UNLOCKING..." : "UNLOCK"
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: container.doLogin()
                }
            }
        }
    }
    Popup {
        id: userPopup

        focus: true
        height: (typeof userModel !== "undefined") ? Math.min(200, userModel.count * 40 + 20) : 100
        modal: true
        width: 260
        x: (parent ? (parent.width - width) / 2 : 0)
        y: (parent ? (parent.height - height) / 2 : 0)

        background: Rectangle {
            border.color: container.inputBorderColor
            border.width: 1
            color: container.cardBgColor
            radius: 14
        }

        ListView {
            id: userList

            anchors.fill: parent
            anchors.margins: 10
            clip: true
            currentIndex: container.userIndex
            model: (typeof userModel !== "undefined") ? userModel : null
            spacing: 5

            delegate: ItemDelegate {
                height: 35
                width: parent.width

                background: Rectangle {
                    color: (index === container.userIndex) ? container.btnPrimaryBgColor : "transparent"
                    radius: 8
                }
                contentItem: Text {
                    color: container.textPrimaryColor
                    font.pixelSize: 13
                    text: {
                        var mIdx = userModel.index(index, 0);
                        var d = userModel.data(mIdx, Qt.DisplayRole);
                        var n_r = userModel.data(mIdx, Qt.UserRole + 1);
                        var r = userModel.data(mIdx, Qt.UserRole + 2);
                        var e = userModel.data(mIdx, Qt.EditRole);
                        return cleanName(d ? d : (r ? r : (n_r ? n_r : e)));
                    }
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: {
                    container.userIndex = index;
                    userPopup.close();
                }
            }
        }
    }
    Popup {
        id: sessionPopup

        focus: true
        height: (typeof sessionModel !== "undefined") ? Math.min(200, sessionModel.count * 40 + 20) : 100
        modal: true
        width: 260
        x: (parent ? (parent.width - width) / 2 : 0)
        y: (parent ? (parent.height - height) / 2 : 0)

        background: Rectangle {
            border.color: container.inputBorderColor
            border.width: 1
            color: container.cardBgColor
            radius: 14
        }

        ListView {
            anchors.fill: parent
            anchors.margins: 10
            clip: true
            model: (typeof sessionModel !== "undefined") ? sessionModel : null
            spacing: 5

            delegate: ItemDelegate {
                height: 35
                width: parent.width

                background: Rectangle {
                    color: index === container.sessionIndex ? container.btnPrimaryBgColor : "transparent"
                    radius: 8
                }
                contentItem: Text {
                    color: container.textPrimaryColor
                    elide: Text.ElideRight
                    font.pixelSize: 13
                    text: model.name
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: {
                    container.sessionIndex = index;
                    sessionPopup.close();
                }
            }
        }
    }
}
