#!/bin/bash

interface_diagnosis() {
 
     	local INTERFACE
	local TYPE
	local STATE
	local CARRIER
	local MAC
	local MTU
    # Detect the primary network interface
INTERFACE=$(ip route | awk '/^default/ {print $5; exit}')

# Android/Termux may not expose a default route
if [ -z "$INTERFACE" ]; then
    INTERFACE=$(ip -o -4 addr show up scope global |
        awk '$2 != "lo" {print $2; exit}')
fi

# Stop if no usable interface was found
if [ -z "$INTERFACE" ]; then
    echo "❌ No active network interface found."
    return
fi

# Identify interface type
if [[ "$INTERFACE" == wl* || "$INTERFACE" == wlan* ]]; then
    TYPE="Wireless"
elif [[ "$INTERFACE" == en* || "$INTERFACE" == eth* ]]; then
    TYPE="Ethernet"
else
    TYPE="Other"
fi

  module_header "Interface Diagnostics"
 
    section "Network Interface"

    info_field "Interface" "$INTERFACE"
    info_field "Interface Type" "$TYPE"

STATE=$(cat /sys/class/net/$INTERFACE/operstate)
IPV4=$(ip -4 addr show "$INTERFACE" | awk '/inet / {print $2}')
status_field "Status" "${STATE^^}" "UP"

if [ -f "/sys/class/net/$INTERFACE/carrier" ]; then
    CARRIER=$(cat "/sys/class/net/$INTERFACE/carrier")
else
    CARRIER=0
fi
if [ "$CARRIER" = "1" ]; then
    if [ "$TYPE" = "Wireless" ]; then
    success_field "Connection" "Connected"
else
    success_field "Ethernet Link    : Connected"
fi
else
    error_field "Link : Disconnected"
fi


MAC=$(cat /sys/class/net/$INTERFACE/address)
info_field "MAC Address" "$MAC"

IPV4=$(ip -4 addr show "$INTERFACE" | awk '/inet / {print $2}')
info_field "IPv4 Address" "$IPV4"

GATEWAY=$(ip route | awk '/default/ {print $3}' | head -n1)
info_field "Default Gateway" "$GATEWAY"

MTU=$(cat /sys/class/net/$INTERFACE/mtu)
info_field "MTU" "$MTU"
divider
section "Health Summary"

if [ "$STATE" = "up" ]; then
    success_field "Interface Status" "Healthy"
else
    error "Interface is not operational."
fi

if [ -f /sys/class/net/$INTERFACE/carrier ]; then
    if [ "$CARRIER" = "1" ]; then
    if [ "$TYPE" = "Wireless" ]; then
        success_field "Connection" "Connected"
    else
        success_field "Ethernet Link" " Connected"
    fi
else
    error_field "Link" " Disconnected"
fi 
fi

if [[ "$JCB_MODE" == "teacher" ]]; then
    teacher_interface_explanation "$INTERFACE"

    echo
    section "Interface Diagnosis"

    if [[ "$STATE" == "up" ]]; then
        success "The interface is operational."
        echo
        echo "  The operating system reports the interface"
        echo "  as UP, which means it is available for"
        echo "  network communication."
    else
        error "The interface is not operational."
        echo
        echo "  The operating system reports the interface"
        echo "  as DOWN."
        echo
        echo "  Possible causes include:"
        echo "  - Interface disabled"
        echo "  - Wi-Fi disconnected"
        echo "  - Ethernet cable disconnected"
        echo "  - Network adapter problem"
    fi

    echo
    section "Connection Status"

    if [[ "$CARRIER" == "1" ]]; then
        success "A network link is detected."
        echo
        echo "  The interface has an active connection"
        echo "  to the network."
    else
        error "No active network link detected."
        echo
        echo "  The interface exists, but JCB cannot detect"
        echo "  an active network connection."
    fi
fi

}
