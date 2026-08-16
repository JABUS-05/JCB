#!/bin/bash

health_report() {

    module_header "Network Health Report"

    local HEALTH_STATUS="HEALTHY"

    section "Interface"

    INTERFACE=$(ip route | awk '/default/ {print $5}' | head -n1)
    IPV4=$(ip -4 addr show "$INTERFACE" | awk '/inet / {print $2}' | head -n1)
    GATEWAY=$(ip route | awk '/default/ {print $3}' | head -n1)

    if [[ -n "$INTERFACE" ]]; then
        success_field "Interface" "$INTERFACE"
    else
        error_field "Interface" "NOT FOUND"
        HEALTH_STATUS="DEGRADED"
    fi
if [[ "$JCB_MODE" == "teacher" && -n "$INTERFACE" ]]; then
    teacher_interface_explanation "$INTERFACE"
fi
    if [[ -n "$IPV4" ]]; then
        success_field "IPv4 Address" "$IPV4"
    else
        error_field "IPv4 Address" "NOT ASSIGNED"
        HEALTH_STATUS="DEGRADED"
    fi
if [[ "$JCB_MODE" == "teacher" && -n "$IPV4" ]]; then
    teacher_ipv4_explanation "$IPV4"
fi
    if [[ -n "$GATEWAY" ]]; then
        success_field "Default Gateway" "$GATEWAY"
    else
        error_field "Default Gateway" "NOT FOUND"
        HEALTH_STATUS="DEGRADED"
    fi
if [[ "$JCB_MODE" == "teacher" && -n "$GATEWAY" ]]; then
    teacher_gateway_explanation "$GATEWAY"
fi
    divider

    section "Gateway Connectivity"

    if [[ -n "$GATEWAY" ]]; then
        if ping -c 1 -W 2 "$GATEWAY" >/dev/null 2>&1; then
            success_field "Gateway Reachability" "PASS"
        else
            error_field "Gateway Reachability" "FAIL"
            HEALTH_STATUS="DEGRADED"
        fi
    else
        error_field "Gateway Reachability" "SKIPPED"
        HEALTH_STATUS="DEGRADED"
    fi

    divider

    section "Internet Connectivity"

    if ping -4 -c 1 -W 2 8.8.8.8 >/dev/null 2>&1; then
        success_field "IPv4 Internet" "PASS"
    else
        error_field "IPv4 Internet" "FAIL"
        HEALTH_STATUS="DEGRADED"
    fi

    divider

    section "DNS"

    if resolvectl query google.com >/dev/null 2>&1; then
        success_field "DNS Resolution" "PASS"
    else
        error_field "DNS Resolution" "FAIL"
        HEALTH_STATUS="DEGRADED"
    fi

    divider

    section "Overall Health"

    if [[ "$HEALTH_STATUS" == "HEALTHY" ]]; then
        success_field "Network Status" "HEALTHY"
    else
        warning "Network Status      : DEGRADED"
    fi
}
