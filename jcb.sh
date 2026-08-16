#!/bin/bash

# JABUS COMMAND BRIDGE
# Main Entry Point

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load JCB libraries
source "$BASE_DIR/lib/colors.sh"
source "$BASE_DIR/lib/functions.sh"
source "$BASE_DIR/lib/menu.sh"
source "$BASE_DIR/lib/ui.sh"
source "$BASE_DIR/lib/mode.sh"
source "$BASE_DIR/modules/connectivity.sh"
source "$BASE_DIR/modules/interface.sh"
source "$BASE_DIR/modules/vlan.sh"
source "$BASE_DIR/modules/health.sh"
# Select JCB operating mode
select_mode

# Start JCB
while true; do
    show_menu
    get_menu_choice

    case "$choice" in
        1)
    	     connectivity_diagnostics
    	    ;;
	2)
    		vlan_diagnostics
    		;;
        3)
            info "DHCP diagnostics coming soon."
            pause
            ;;
        4)
            info "OSPF diagnostics coming soon."
            pause
            ;;
        5)
            info "NAT diagnostics coming soon."
            pause
            ;;
        6)
            info "ACL diagnostics coming soon."
            pause
            ;;

	7)
            interface_diagnosis
            pause
            ;;
        8)
            health_report
            pause
            ;;
        0)  
		for i in {1..8};do
		echo -n "." 
		sleep 0.4
		done
            echo
            info "Exiting JCB..."
	
            exit 0
            ;;
        *)
            error "Invalid option."
            pause
            ;;
    esac
done
