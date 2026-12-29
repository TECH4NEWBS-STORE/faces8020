import QtQuick 2.6
import org.nemomobile.systemsettings 1.0
Item {
    readonly property int level: Math.min(status.chargePercentage, 100)
    readonly property bool charging: status.chargerStatus === BatteryStatus.Connected
    BatteryStatus { id: status }
}
