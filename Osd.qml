import QtQuick
import org.kde.kirigami as Kirigami
import org.kde.plasma.core as PlasmaCore
import org.kde.layershell as LayerShell
import org.kde.plasma.workspace.osd

PlasmaCore.Dialog {
    LayoutMirroring.enabled: Application.layoutDirection === Qt.RightToLeft
    LayoutMirroring.childrenInherit: true

    location: PlasmaCore.Types.Floating
    type: PlasmaCore.Dialog.OnScreenDisplay
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    outputOnly: true
    backgroundHints: osd.isLangToggle ? PlasmaCore.Dialog.NoBackground : PlasmaCore.Dialog.StandardBackground

    LayerShell.Window.layer: LayerShell.Window.LayerOverlay
    LayerShell.Window.anchors: LayerShell.Window.AnchorBottom
    LayerShell.Window.margins.bottom: 140
    LayerShell.Window.exclusionZone: -1
    LayerShell.Window.keyboardInteractivity: LayerShell.Window.KeyboardInteractivityNone

    property alias timeout: osd.timeout
    property alias osdValue: osd.osdValue
    property alias osdMaxValue: osd.osdMaxValue
    property alias osdAdditionalText: osd.osdAdditionalText
    property alias icon: osd.icon
    property alias showingProgress: osd.showingProgress

    mainItem: Item {
        implicitWidth: osd.isLangToggle ? osd.implicitWidth : Math.max(Math.min(Screen.desktopAvailableWidth / 2, osd.implicitWidth), Kirigami.Units.gridUnit * 15)
        implicitHeight: osd.implicitHeight

        OsdItem {
            id: osd
            anchors.fill: parent
        }
    }
}
