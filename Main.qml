// import QtQuick
// import QuickShell

// import qs.Commons
// import qs.Services.UI

// Item {
//   property var pluginApi: null
//   property string level: "-"

//   IpcHandler {
//     target: "plugin:scyrox"

//     Process {
//       id: scyroxBatteryProcess
//       command: ["/home/metkm/.config/noctalia/plugins/scyrox-cli", "--battery-level"]
//       running: true
      
//       stdout: StdioCollector {
//         onStreamFinished: root.level = "test"
//       }
//     }

//     Timer {
//       interval: 1000
//       running: true
//       repeat: true
//       onTriggered: scyroxBatteryProcess.running = true
//     }
//   }
// }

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
    id: scyroxBatteryProcess
    command: ["/home/metkm/.config/noctalia/plugins/scyrox/scyrox-cli", "--battery-level"]
    running: true
    
    stdout: StdioCollector {
      onStreamFinished: root.level = text.trim()
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: scyroxBatteryProcess.running = true
  }

  Component.onCompleted: {
    scyroxBatteryProcess.running = true
  }
}
