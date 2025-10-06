import QtQuick 2.11
import QtQuick.Controls 2.4
import QtGraphicalEffects 1.0

Item {
    id: avatarContainer
    width: 120
    height: 120

    property string username: "default"

    Image {
        id: avatarImage
        source: "file:///var/lib/AccountsService/icons/" + username + ".face"
        width: parent.width
        height: parent.height
        fillMode: Image.PreserveAspectCrop
        visible: false
        smooth: true
    }

    OpacityMask {
        anchors.fill: avatarImage
        source: avatarImage
        maskSource: Rectangle {
            width: avatarImage.width
            height: avatarImage.height
            radius: width/2
            visible: false
        }
    }
}