#!/bin/bash

select_mode() {

    while true; do

        print_header

        echo "  Select Operating Mode"
        echo
        echo "  1. Teacher Mode"
        echo "  2. Field Mode"
        echo "  0. Exit"
        echo

        read -rp "Select mode: " mode_choice

        case "$mode_choice" in

            1)
                JCB_MODE="teacher"
                return 0
                ;;

            2)
                JCB_MODE="field"
                return 0
                ;;

            0)
                exit 0
                ;;

            *)
                error "Invalid option."
                pause
                ;;

        esac

    done
}
