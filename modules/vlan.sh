#!/bin/bash

vlan_diagnostics() {

    print_header "VLAN Diagnostics"

    local found=0

    info "Checking VLAN interfaces..."
    echo

    while read -r IFACE; do

        [[ "$IFACE" == "lo" ]] && continue

        if [[ "$IFACE" == *.* ]]; then

            found=1

            PARENT="${IFACE%%.*}"
            VLAN_ID="${IFACE##*.}"
            STATE=$(cat /sys/class/net/"$IFACE"/operstate 2>/dev/null)

            success "VLAN interface detected."
            echo

            info_field "Interface" "$IFACE"
            info_field "Parent" "$PARENT"
            info_field "VLAN ID" "$VLAN_ID"
            status_field "State" "$STATE"

            echo
        fi

    done < <(ls /sys/class/net)

    if [[ $found -eq 0 ]]; then

        warning "No VLAN interfaces detected."
        echo

        echo "Explanation:"
        echo "This computer is operating as a normal network host."
        echo "VLAN tagging is commonly configured on switches,"
        echo "routers, servers, or virtualization hosts."
        echo
        echo "Example VLAN Interfaces:"
        echo "  eth0.10"
        echo "  eth0.20"
        echo
    fi

    echo "Health Summary"
    echo "--------------"

    if [[ $found -eq 0 ]]; then
        success "Status : HEALTHY"
        echo "Reason : No local VLAN interfaces configured."
    else
        success "Status : HEALTHY"
        echo "Reason : VLAN interface(s) detected."
    fi

    pause
}
