import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation {
    id: presentation

    Rectangle {
        anchors.fill: parent
        color: "#181a1f"
        z: -1
    }

    Timer {
        id: advanceTimer
        interval: 6000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        anchors.fill: parent
        Image {
            source: "slide1.jpg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            clip: true
        }
        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 110
            color: "#cc181a1f"
            Column {
                anchors.centerIn: parent
                spacing: 6
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Welcome to MyArch"
                    color: "#ffffff"
                    font.pixelSize: 22
                    font.bold: true
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Fast, minimalist Arch Linux with the LTS kernel and Intel/AMD hardware support."
                    color: "#cbd5e1"
                    font.pixelSize: 13
                }
            }
        }
    }

    Slide {
        anchors.fill: parent
        Image {
            source: "slide2.jpg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            clip: true
        }
        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 110
            color: "#cc181a1f"
            Column {
                anchors.centerIn: parent
                spacing: 6
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Clean Dark Aesthetic"
                    color: "#ffffff"
                    font.pixelSize: 22
                    font.bold: true
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Cinnamon desktop styled with MacTahoe Dark, Qogir-Dark icons, and Noto Sans."
                    color: "#cbd5e1"
                    font.pixelSize: 13
                }
            }
        }
    }

    Slide {
        anchors.fill: parent
        Image {
            source: "slide3.jpg"
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            clip: true
        }
        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 110
            color: "#cc181a1f"
            Column {
                anchors.centerIn: parent
                spacing: 6
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Developer & Container Ready"
                    color: "#ffffff"
                    font.pixelSize: 22
                    font.bold: true
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Preconfigured with Docker, OpenJDK 21, VS Code, Antigravity IDE, Chrome, and Paru."
                    color: "#cbd5e1"
                    font.pixelSize: 13
                }
            }
        }
    }

    function onActivate() {
        presentation.currentSlide = 0;
    }

    function onLeave() {
    }
}
