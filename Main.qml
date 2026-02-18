import QtQuick
import QtQuick.Layouts

import Quickshell.Io
import Quickshell

import qs.Commons
import qs.Widgets

Item {
  id: root

  property string level: "-"

    // Plugin API (injected by PluginService)
  property var pluginApi: null

  property ShellScreen screen
  property string widgetId: ""
  property string section: ""

  Process {
    id: process
    command: ["/home/metkm/.config/noctalia/plugins/scyrox/scyrox-cli", "--battery-level"]
    running: true
    
    stdout: StdioCollector {
      onStreamFinished: {
        root.level = text.trim()
      }
    }
  }

  Timer {
    interval: 3600000
    running: true
    repeat: true
    onTriggered: process.running = true
  }

  Component.onCompleted: {
    process.running = true
  }

  function reRunProcess() {
    process.running = true
  }
}
