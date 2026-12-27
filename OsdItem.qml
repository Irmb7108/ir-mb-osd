import QtQuick
import QtQuick.Layouts
import org.kde.plasma.components as PlasmaComponents3
import org.kde.plasma.extras as PlasmaExtras
import org.kde.kirigami as Kirigami

Item {
    id: root

    property int timeout: 1800
    property var osdValue
    property int osdMaxValue: 100
    property string osdAdditionalText: ""
    property string icon
    property bool showingProgress: false

    readonly property string rawText: (!root.showingProgress && root.osdValue !== undefined && root.osdValue !== null) ? String(root.osdValue) : ""
    readonly property string lowerText: rawText.toLowerCase()
    readonly property bool isPersian: lowerText.indexOf("persian") !== -1 || lowerText.indexOf("farsi") !== -1 || lowerText === "fa" || lowerText === "ir"
    readonly property bool isEnglish: lowerText.indexOf("english") !== -1 || lowerText.indexOf("united states") !== -1 || lowerText === "en" || lowerText === "us"
    readonly property bool isLangToggle: !root.showingProgress && (isPersian || isEnglish)

    implicitWidth: isLangToggle ? langBox.width : stdRow.implicitWidth
    implicitHeight: isLangToggle ? langBox.height : stdRow.implicitHeight

    function formatPercent(number) {
        return i18nc("Percentage value", "%1%", number);
    }

    // Red Protocol x macOS sliding EN | FA toggle
    Rectangle {
        id: langBox
        visible: root.isLangToggle
        anchors.centerIn: parent
        width: 172
        height: 48
        radius: 24
        color: "#E8060F16"
        border.color: root.isPersian ? "#88FF3344" : "#8825D8DF"
        border.width: 1
        Behavior on border.color { ColorAnimation { duration: 180 } }

        Rectangle {
            id: thumb
            y: 5
            x: root.isPersian ? 88 : 5
            width: 79
            height: 38
            radius: 19
            color: root.isPersian ? "#FF3344" : "#25D8DF"
            Behavior on x { NumberAnimation { duration: 170; easing.type: Easing.OutCubic } }
            Behavior on color { ColorAnimation { duration: 170 } }
        }

        Row {
            anchors.fill: parent
            anchors.margins: 5
            spacing: 4

            Text {
                width: 79
                height: 38
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "EN"
                color: root.isPersian ? "#6E8D96" : "#060F16"
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 15
                font.bold: true
                font.letterSpacing: 1.0
            }

            Text {
                width: 79
                height: 38
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "FA"
                color: root.isPersian ? "#FFFFFF" : "#6E8D96"
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 15
                font.bold: true
                font.letterSpacing: 1.0
            }
        }
    }

    // Standard layout for volume, brightness & other OSDs
    RowLayout {
        id: stdRow
        visible: !root.isLangToggle
        anchors.fill: parent
        spacing: Kirigami.Units.largeSpacing

        Kirigami.Icon {
            id: iconItem
            Layout.leftMargin: Kirigami.Units.smallSpacing
            Layout.preferredWidth: Kirigami.Units.iconSizes.medium
            Layout.preferredHeight: Kirigami.Units.iconSizes.medium
            Layout.alignment: Qt.AlignVCenter
            source: root.icon + (Application.layoutDirection === Qt.RightToLeft ? "-rtl" : "")
            visible: valid
        }

        ColumnLayout {
            spacing: Kirigami.Units.smallSpacing
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.topMargin: Kirigami.Units.smallSpacing
            Layout.bottomMargin: Kirigami.Units.smallSpacing
            Layout.alignment: Qt.AlignVCenter

            PlasmaExtras.Heading {
                id: label
                Layout.fillWidth: true
                Layout.leftMargin: iconItem.valid ? 0 : Kirigami.Units.smallSpacing
                Layout.rightMargin: Kirigami.Units.smallSpacing
                level: 3
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                textFormat: Text.PlainText
                wrapMode: Text.NoWrap
                elide: Text.ElideRight
                text: (root.showingProgress ? root.osdAdditionalText : root.osdValue) ?? ""
                visible: text != ""
            }

            RowLayout {
                visible: root.showingProgress
                spacing: Kirigami.Units.smallSpacing

                PlasmaComponents3.ProgressBar {
                    id: progressBar
                    Layout.leftMargin: iconItem.valid ? 0 : Kirigami.Units.smallSpacing
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    Layout.minimumWidth: 0
                    Layout.rightMargin: Kirigami.Units.smallSpacing
                    from: 0
                    to: root.osdMaxValue
                    value: Number(root.osdValue)
                }

                TextMetrics {
                    id: widestLabelSize
                    text: root.formatPercent(root.osdMaxValue)
                    font: percentageLabel.font
                }

                PlasmaExtras.Heading {
                    id: percentageLabel
                    Layout.rightMargin: Kirigami.Units.smallSpacing
                    Layout.fillHeight: true
                    Layout.preferredWidth: Math.ceil(widestLabelSize.advanceWidth)
                    Layout.alignment: Qt.AlignVCenter
                    level: 3
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: root.formatPercent(progressBar.value)
                    textFormat: Text.PlainText
                    wrapMode: Text.NoWrap
                    visible: root.showingProgress
                    font.features: Object.assign({}, Kirigami.Theme.defaultFont.features, { "tnum": 1 })
                    color: progressBar.value <= 100 ? Kirigami.Theme.textColor : (progressBar.value <= 125 ? Kirigami.Theme.neutralTextColor : Kirigami.Theme.negativeTextColor)
                }
            }
        }
    }
}
