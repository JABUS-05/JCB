#!/bin/bash

# JCB Main Menu

show_menu() {
    print_header

    if [[ "$JCB_MODE" == "teacher" ]]; then
        echo -e "${YELLOW}  Mode: TEACHER${RESET}"
    elif [[ "$JCB_MODE" == "field" ]]; then
        echo -e "${GREEN}  Mode: FIELD${RESET}"
    fi

    echo
    echo "  1. Connectivity Diagnostics"
    echo "  2. VLAN Diagnostics"
    echo "  3. DHCP Diagnostics"
    echo "  4. OSPF Diagnostics"
    echo "  5. NAT Diagnostics"
    echo "  6. ACL Diagnostics"
    echo "  7. Interface Diagnostics"
    echo "  8. Network Health Report"
    echo "  0. Exit"
    echo
}

get_menu_choice() {
    read -rp "Select an option: " choice
}
