import QtQuick 2.6
import QOfono 0.2
import Sailfish.Telephony 1.0
Item {
    readonly property int bars: net.status === "registered" || net.status === "roaming"
                                ? Math.max(0, Math.min(5, Math.floor((net.strength + 19) / 20))) : -1
    SimManager { id: sims }
    OfonoNetworkRegistration { id: net; modemPath: sims.activeModem }
}
