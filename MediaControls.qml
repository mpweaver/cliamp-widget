import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "user.media-controls"

  readonly property var mediaService: bar?.shell?.firstPartyServiceFor("omarchy.media")
  readonly property var player: {
    if (!mediaService) return null

    const players = mediaService.players || []
    for (let i = 0; i < players.length; i++) {
      const candidate = players[i]
      const key = String(mediaService.playerKey(candidate) || "").toLowerCase()
      const identity = String(candidate.identity || "").toLowerCase()
      if (key.indexOf("cliamp") !== -1 || identity === "cliamp") return candidate
    }

    return null
  }
  readonly property bool hasPlayer: player !== null
  readonly property string title: player ? (player.trackTitle || "Unknown track") : "Nothing playing"
  readonly property string artist: player ? (player.trackArtist || "") : ""
  readonly property string nowPlaying: artist ? title + " — " + artist : title
  readonly property string musicLibrary: Quickshell.env("HOME") + "/Music"
  property bool cliampRunning: false

  implicitWidth: controls.implicitWidth
  implicitHeight: barSize

  function action(name) {
    if (mediaService && player)
      mediaService.runAction(name, false, mediaService.playerKey(player))
  }

  function handleClick(button, actionName) {
    if (!cliampRunning) {
      cliampRunning = true
      Quickshell.execDetached(["ghostty", "-e", "cliamp", musicLibrary])
      return
    }

    action(actionName)
  }

  Process {
    id: cliampCheck
    command: ["pgrep", "-x", "cliamp"]
    onExited: function(exitCode) { root.cliampRunning = exitCode === 0 }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: if (!cliampCheck.running) cliampCheck.running = true
  }

  Row {
    id: controls
    anchors.centerIn: parent
    spacing: Style.space(1)

    BarIconButton {
      bar: root.bar
      text: "󰒮"
      tooltipText: root.hasPlayer ? root.nowPlaying + "\nPrevious track" : "CLIAMP is not running\nClick to open your music library"
      dimmed: !root.hasPlayer || !root.player.canGoPrevious
      pressable: !root.cliampRunning || (root.hasPlayer && root.player.canGoPrevious)
      onPressed: function(button) {
        root.handleClick(button, "previous")
      }
    }

    BarIconButton {
      bar: root.bar
      text: root.player && root.player.isPlaying ? "󰏤" : "󰐊"
      tooltipText: root.hasPlayer ? root.nowPlaying + (root.player && root.player.isPlaying ? "\nPause" : "\nPlay") : "CLIAMP is not running\nClick to open your music library"
      dimmed: !root.hasPlayer
      pressable: !root.cliampRunning || root.hasPlayer
      onPressed: function(button) {
        root.handleClick(button, "playPause")
      }
    }

    BarIconButton {
      bar: root.bar
      text: "󰒭"
      tooltipText: root.hasPlayer ? root.nowPlaying + "\nNext track" : "CLIAMP is not running\nClick to open your music library"
      dimmed: !root.hasPlayer || !root.player.canGoNext
      pressable: !root.cliampRunning || (root.hasPlayer && root.player.canGoNext)
      onPressed: function(button) {
        root.handleClick(button, "next")
      }
    }
  }
}
