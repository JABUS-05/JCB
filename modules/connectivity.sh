#!/bin/bash

# JCB Connectivity Diagnostics

connectivity_diagnostics() {
    print_header

    echo "JCB Connectivity Diagnostics"
    echo "============================"
    echo

    INTERFACE=$(ip route | awk '/default/ {print $5}' | head -n1)
GATEWAY=$(ip route | awk '/default/ {print $3}' | head -n1)

if [[ -z "$INTERFACE" ]]; then
    error "No active network interface found."
    pause
    return
fi

if [[ -z "$GATEWAY" ]]; then
    error "No default gateway found."
    pause
    return
fi

    echo
    info "Interface       : $INTERFACE"
info "Default Gateway : $GATEWAY"
echo
info "Testing gateway connectivity..."
    echo

    if ping -c 4 -W 2 "$GATEWAY" > /tmp/jcb_ping_result 2>&1; then
        success "Host is reachable."
    else
        error "Host is unreachable."
    fi

    echo
    echo "Gateway Ping results:"
    cat /tmp/jcb_ping_result

    rm -f /tmp/jcb_ping_result

echo
info "Testing DNS resolution..."

if resolvectl query google.com > /tmp/jcb_dns_result 2>&1; then
    success "DNS resolution is working."
else
    error "DNS resolution failed."
fi

echo
echo "DNS Results:"
cat /tmp/jcb_dns_result
rm -f /tmp/jcb_dns_result

pause
}

