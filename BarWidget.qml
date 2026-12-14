import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Services.Mpris
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "zav.spotifast"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property var player: Mpris.players.values.find(p => p.dbusName === "org.mpris.MediaPlayer2.spotifast") || null
  property bool popupOpen: false
  function close() { popupOpen = false }
  onPlayerChanged: if (!player) close()

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    iconComponent: Component {
      Shape {
        width: 32
        height: 32
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
          fillColor: button.foreground
          strokeWidth: -1
          // Cut the waveform out of the disc so the bar shows through.
          fillRule: ShapePath.OddEvenFill
          PathSvg {
            path: "M0 16a16 16 0 1 0 32 0a16 16 0 1 0 -32 0Z"
                + "M5 14a1.25 1.25 0 0 1 2.5 0v4a1.25 1.25 0 0 1 -2.5 0Z"
                + "M9.875 10a1.25 1.25 0 0 1 2.5 0v12a1.25 1.25 0 0 1 -2.5 0Z"
                + "M14.75 7a1.25 1.25 0 0 1 2.5 0v18a1.25 1.25 0 0 1 -2.5 0Z"
                + "M19.625 10a1.25 1.25 0 0 1 2.5 0v12a1.25 1.25 0 0 1 -2.5 0Z"
                + "M24.5 14a1.25 1.25 0 0 1 2.5 0v4a1.25 1.25 0 0 1 -2.5 0Z"
          }
        }
      }
    }
    tooltipText: root.player ? "Spotifast" : strings.t("open")
    pressFeedbackButtons: Qt.LeftButton | Qt.MiddleButton
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.LeftButton) {
        if (root.player) root.popupOpen = !root.popupOpen
        else Quickshell.execDetached(["gtk-launch", "spotifast"])
      } else if (mouseButton === Qt.MiddleButton && root.player?.canTogglePlaying) {
        root.player.togglePlaying()
      }
    }
    onWheelMoved: function(delta) {
      if (delta && root.player?.volumeSupported)
        root.player.volume = Math.max(0, Math.min(1, root.player.volume + delta / 120 * 0.05))
    }
  }

  PopupCard {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(336))
    contentHeight: popup.fittedContentHeight(controls.implicitHeight)

    Player {
      id: controls
      width: parent.width
      bar: root.bar
      player: popup.visible ? root.player : null
      labels: strings
    }
  }
}
