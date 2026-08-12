#!/bin/bash

# JABUS COMMAND BRIDGE
# Main Entry Point

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load JCB libraries
source "$BASE_DIR/lib/colors.sh"
source "$BASE_DIR/lib/functions.sh"
source "$BASE_DIR/lib/menu.sh"

# Start JCB
while true; do
    show_menu
    get_menu_choice

    case "$choice" in
        1)
            print_info "Connectivity diagnostics coming soon."
            pause
            ;;
        2)
            print_info "VLAN diagnostics coming soon."
            pause
            ;;
        3)
            print_info "DHCP diagnostics coming soon."
            pause
            ;;
        4)
            print_info "OSPF diagnostics coming soon."
            pause
            ;;
        5)
            print_info "NAT diagnostics coming soon."
            pause
            ;;
        6)
            print_info "ACL diagnostics coming soon."
            pause
            ;;
        0)
            echo
            print_info "Exiting JCB..."
            exit 0
            ;;
        *)
            print_error "Invalid option."
            pause
            ;;
    esac
done
