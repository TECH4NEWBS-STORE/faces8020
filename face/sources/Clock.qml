import QtQuick 2.6
import Nemo.Time 1.0
WallClock {
    property bool lit
    enabled: lit
    updateFrequency: WallClock.Minute
}
