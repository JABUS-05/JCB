#!/bin/bash

health_report() {

    module_header "Network Health Report"

    section "Interface"

    INTERFACE=$(ip route | awk '/default/ {print $5}' | head -n1)
    IPV4=$(ip -4 addr show "$INTERFACE" | awk '/inet / {print $2}')
    GATEWAY=$(ip route | awk '/default/ {print $3}' | head -n1)

    if [[ -n "$INTERFACE" ]]; then
        success_field "Interface" "$INTERFACE"
    else
        error_field "Interface" "NOT FOUND"
    fi

    if [[ -n "$IPV4" ]]; then
        success_field "IPv4 Address" "$IPV4"
    else
        error_field "IPv4 Address" "NOT ASSIGNED"
    fi

    if [[ -n "$GATEWAY" ]]; then
        success_field "Default Gateway" "$GATEWAY"
    else
        error_field "Default Gateway" "NOT FOUND"
    fi

    divider

    section "Gateway Connectivity"

    if [[ -n "$GATEWAY" ]]; then
        if ping -c 1 -W 2 "$GATEWAY" >/dev/null 2>&1; then
            success_field "Gateway Reachability" "PASS"
        else
            error_field "Gateway Reachability" "FAIL"
        fi
    else
        error_field "Gateway Reachability" "SKIPPED"
    fi

    divider

    section "Internet Connectivity"

if ping -4 -c 1 -W 2 8.8.8.8 >/dev/null 2>&1; then
    success_field "IPv4 Internet" "PASS"
else
    error_field "IPv4 Internet" "FAIL"
fi

divider

section "DNS"

if resolvectl query google.com >/dev/null 2>&1; then
    success_field "DNS Resolution" "PASS"
else
    error_field "DNS Resolution" "FAIL"
fi

divider
}
