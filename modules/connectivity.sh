#!/bin/bash

# JCB Connectivity Diagnostics

connectivity_diagnostics() {
    print_header

    echo "JCB Connectivity Diagnostics"
    echo "============================"
    echo

    read -rp "Enter target IP or hostname: " target

    if [[ -z "$target" ]]; then
        print_error "No target provided."
        pause
        return
    fi

    echo
    print_info "Testing connectivity to $target..."
    echo

    if ping -c 4 -W 2 "$target" > /tmp/jcb_ping_result 2>&1; then
        print_success "Host is reachable."
    else
        print_error "Host is unreachable."
    fi

    echo
    echo "Ping results:"
    cat /tmp/jcb_ping_result

    rm -f /tmp/jcb_ping_result

    pause
}
