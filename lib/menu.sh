#!/bin/bash

# JCB Main Menu

show_menu() {
    print_header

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

