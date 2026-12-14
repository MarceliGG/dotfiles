//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
import Quickshell
import QtQuick

import qs.modules
import qs.services

ShellRoot {
    Component.onCompleted: {
        OsdState;
        Audio;
        NotifServer;
        PolkitAgent;
    }

    Lockscreen {}

    Variants {
        model: Quickshell.screens.filter(s => s.model !== "").slice(0, 1)
        Scope {
            id: variantScope
            required property ShellScreen modelData

            Bar {
                screen: variantScope.modelData
            }
            Notifications {
                screen: variantScope.modelData
            }
            Osd {
                screen: variantScope.modelData
            }
            Polkit {
                screen: variantScope.modelData
            }
        }
    }

    SystemClock {
        id: sys_clock
        precision: SystemClock.Minutes
        readonly property string icon: ["󱑊", "󱐿", "󱑀", "󱑁", "󱑂", "󱑃", "󱑄", "󱑅", "󱑆", "󱑇", "󱑈", "󱑉"][date.getHours() % 12]
    }

    Timer {
        interval: 1000 * 60 * 10
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: Quickshell.execDetached(["sh", "-c", 'f="$(find "$HOME/Pictures/Wallpapers" -type f \\( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" \\) | shuf -n 1)"; [ -n "$f" ] && awww img "$f"'])
    }
}
