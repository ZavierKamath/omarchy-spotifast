import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Column {
  id: root
  required property var player
  required property QtObject bar
  required property var labels
  readonly property color ink: Commons.Color.popups.text
  readonly property string art: player?.trackArtUrl || ""
  spacing: Style.space(12)

  component Label: Text {
    textFormat: Text.PlainText
    color: root.ink
    font.family: Style.font.family
    font.pixelSize: Style.font.body
    elide: Text.ElideRight
  }

  component Transport: Button {
    foreground: root.ink
    iconSize: Style.font.iconLarge
    opacity: enabled ? 1 : 0.4
    anchors.verticalCenter: parent.verticalCenter
  }

  Row {
    width: parent.width
    spacing: Style.space(14)

    Rectangle {
      width: Style.space(96)
      height: width
      anchors.verticalCenter: parent.verticalCenter
      color: Style.normalFillFor(root.ink, Commons.Color.accent)
      Label {
        anchors.centerIn: parent
        visible: cover.status !== Image.Ready
        text: "󰝚"
        font.pixelSize: Style.font.displayLarge
      }
      SizedImage {
        id: cover
        anchors.fill: parent
        url: /^https:\/\/i\.scdn\.co\/image\/[a-f0-9]{40}$/.test(root.art) ? root.art : ""
        cache: false
      }
    }

    Column {
      width: parent.width - Style.space(96) - parent.spacing
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(4)
      Label {
        width: parent.width
        text: root.player?.trackTitle?.slice(0, 512) || root.labels.t("idle")
        font.pixelSize: Style.font.subtitle
        font.bold: true
        maximumLineCount: 2
        wrapMode: Text.Wrap
      }
      Label {
        width: parent.width
        text: root.player?.trackArtist?.slice(0, 512) || ""
        visible: text !== ""
        opacity: 0.75
        maximumLineCount: 1
      }
      Row {
        spacing: Style.space(6)
        LayoutMirroring.enabled: false
        LayoutMirroring.childrenInherit: true
        Transport {
          iconText: "󰒮"
          tooltipText: root.labels.t("previous")
          enabled: !!root.player?.canGoPrevious
          onClicked: root.player?.previous()
        }
        Transport {
          iconText: root.player?.isPlaying ? "󰏤" : "󰐊"
          tooltipText: root.labels.t(root.player?.isPlaying ? "pause" : "play")
          active: true
          horizontalPadding: Style.spacing.panelGap
          enabled: !!root.player?.canTogglePlaying
          onClicked: root.player?.togglePlaying()
        }
        Transport {
          iconText: "󰒭"
          tooltipText: root.labels.t("next")
          enabled: !!root.player?.canGoNext
          onClicked: root.player?.next()
        }
      }
    }
  }

  Row {
    width: parent.width
    spacing: Style.space(8)
    enabled: !!root.player?.volumeSupported
    opacity: enabled ? 1 : 0.4
    Label {
      id: speaker
      anchors.verticalCenter: parent.verticalCenter
      text: volume.liveValue === 0 ? "󰖁" : volume.liveValue < 0.5 ? "󰖀" : "󰕾"
      font.pixelSize: Style.font.iconLarge
    }
    PanelSlider {
      id: volume
      bar: root.bar
      width: parent.width - speaker.width - percent.width - 2 * parent.spacing
      value: root.player?.volumeSupported ? root.player.volume : 0
      fillColor: Commons.Color.accent
      Accessible.name: root.labels.t("volume")
      onMoved: function(v) {
        if (root.player?.volumeSupported) root.player.volume = v
      }
    }
    Label {
      id: percent
      anchors.verticalCenter: parent.verticalCenter
      width: Style.space(44)
      horizontalAlignment: Text.AlignRight
      font.pixelSize: Style.font.bodySmall
      text: parent.enabled ? I18n.formatNumber(Math.round(volume.liveValue * 100)) + "%" : ""
    }
  }
}
