import QtQuick

Column {
    id: root

    property string text: "n/a"
    property string icon: ""
    property color color: "#ddd"

    Text {
        id: iconlabel
        height: 24
        x: (root.width - width) / 2
        font.pixelSize: 18
        color: root.color
        font.family: "JetBrainsMono Nerd Font"
        text: root.icon
    }

    Item {
        height: label.implicitWidth
        anchors.horizontalCenter: parent.horizontalCenter
        implicitWidth: bar.width
        Text {
            id: label
            transformOrigin: Item.TopLeft
            x: (root.width - height) / 2
            y: label.implicitWidth
            rotation: -90
            color: root.color
            font.pixelSize: 14
            text: root.text
        }
    }
}
