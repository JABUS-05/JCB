#!/bin/bash

interface_diagnosis() {
 
     	local INTERFACE
	local TYPE
	local STATE
	local CARRIER
	local MAC
	local MTU
    INTERFACE=$(ip route | awk '/default/ {print $5}' | head -n1)
if [[ "$INTERFACE" == wl* ]]; then
    TYPE="Wireless"
elif [[ "$INTERFACE" == en* ]]; then
    TYPE="Ethernet"
else
    TYPE="Unknown"
fi
    if [ -z "$INTERFACE" ]; then
        echo "❌ No active network interface found."
        return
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

}
