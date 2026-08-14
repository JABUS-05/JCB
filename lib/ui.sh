#!/bin/bash

module_header() {

    echo
    echo -e "${CYAN}${BOLD}"
    echo "═══════════════════════════════════════════════"
    printf "              %s\n" "$1"
    echo "═══════════════════════════════════════════════"
    echo -e "${RESET}"

}

section() {

    echo
    echo -e "${BLUE}${BOLD}$1${RESET}"

}

divider() {

    echo "───────────────────────────────────────────────"

}
