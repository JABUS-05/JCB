#!/bin/bash

# JCB Connectivity Diagnostics

connectivity_diagnostics() {
    print_header

    echo "JCB Connectivity Diagnostics"
    echo "============================"
    echo

# Detect the primary interface and gateway
ROUTE_INFO=$(ip route get 8.8.8.8 2>/dev/null)

INTERFACE=$(echo "$ROUTE_INFO" | awk '{
    for (i=1; i<=NF; i++)
        if ($i == "dev") {
            print $(i+1)
            exit
        }
}')

GATEWAY=$(echo "$ROUTE_INFO" | awk '{
    for (i=1; i<=NF; i++)
        if ($i == "via") {
            print $(i+1)
            exit
        }
}')
if [[ -z "$INTERFACE" ]]; then
    error "No active network interface found."

    if [[ "$JCB_MODE" == "teacher" ]]; then
        echo
        section "Connectivity Teacher Explanation"

        echo "JCB could not detect an active network interface."
        echo
        echo "A network interface is the hardware or virtual"
        echo "adapter that allows the computer to communicate"
        echo "with a network."
        echo
        echo "Examples include:"
        echo "  Wi-Fi      → wlp0s20f3"
        echo "  Ethernet   → eno1"
        echo
        echo "If no active interface is available, the computer"
        echo "cannot currently communicate through that network"
        echo "connection."
        echo
        echo "Possible causes include:"
        echo "  - Wi-Fi is turned off"
        echo "  - Ethernet cable is disconnected"
        echo "  - Network adapter is disabled"
        echo "  - NetworkManager has not established a connection"
        echo
        echo "Troubleshooting idea:"
        echo "  First check whether the network interface is"
        echo "  enabled and connected."
    fi

    pause
    return
fi

if [[ -z "$GATEWAY" ]]; then
    error "No default gateway found."

    if [[ "$JCB_MODE" == "teacher" ]]; then
        echo
        section "Gateway Teacher Explanation"

        echo "JCB detected a network interface, but no default"
        echo "gateway is currently configured."
        echo
        echo "The default gateway is normally the router or"
        echo "Layer 3 device that forwards traffic to other"
        echo "networks."
        echo
        echo "Without a default gateway, your computer may still"
        echo "communicate with devices on its local network,"
        echo "but it normally cannot reach other networks."
        echo
        echo "Possible causes include:"
        echo "  - DHCP did not provide a gateway"
        echo "  - Incorrect IP configuration"
        echo "  - Network connection is incomplete"
        echo "  - Router or Layer 3 device is unavailable"
        echo
        echo "Troubleshooting idea:"
        echo "  Check the IP address, subnet mask, and default"
        echo "  gateway configuration."
    fi

    pause
    return
fi

    echo
    info "Interface       : $INTERFACE"
info "Default Gateway : $GATEWAY"
echo
info "Testing gateway connectivity..."
    echo

echo "Gateway Ping results:"
echo

if ping -c 4 -W 2 "$GATEWAY"; then
    GATEWAY_REACHABLE=true
    success "Host is reachable."
else
    GATEWAY_REACHABLE=false
    error "Host is unreachable."
fi
echo
info "Testing DNS resolution..."

DNS_RESULT=""

if command -v resolvectl >/dev/null 2>&1; then
    DNS_RESULT=$(resolvectl query google.com 2>&1)
elif command -v getent >/dev/null 2>&1; then
    DNS_RESULT=$(getent hosts google.com 2>&1)
elif command -v nslookup >/dev/null 2>&1; then
    DNS_RESULT=$(nslookup google.com 2>&1)
elif command -v ping >/dev/null 2>&1; then
    DNS_RESULT=$(ping -c 1 -W 2 google.com 2>&1)
else
    DNS_RESULT="No supported DNS diagnostic tool found."
fi

if [[ "$DNS_RESULT" != "No supported DNS diagnostic tool found." ]] &&
   [[ "$DNS_RESULT" != *"Name or service not known"* ]] &&
   [[ "$DNS_RESULT" != *"Temporary failure in name resolution"* ]] &&
   [[ "$DNS_RESULT" != *"NXDOMAIN"* ]]; then
    success "DNS resolution is working."
else
    error "DNS resolution failed."
fi

echo
echo "DNS Results:"
echo "$DNS_RESULT"
if [[ "$JCB_MODE" == "teacher" ]]; then
    teacher_interface_explanation "$INTERFACE"
    teacher_gateway_explanation "$GATEWAY"

    echo
    section "Connectivity Explanation"

    if [[ "$GATEWAY_REACHABLE" == true ]]; then
        success "The default gateway is reachable."
        echo
        echo "  This means your device can communicate"
        echo "  with the local Layer 3 gateway."
    else
        error "The default gateway is unreachable."
        echo
        echo "  This means communication with the local"
        echo "  Layer 3 gateway is failing."
        echo
        echo "  Possible causes include:"
        echo "  - Wi-Fi or Ethernet connection problems"
        echo "  - Incorrect IP configuration"
        echo "  - Incorrect default gateway"
        echo "  - VLAN or switching problems"
        echo "  - Gateway device is unavailable"
    fi
fi

pause

}

