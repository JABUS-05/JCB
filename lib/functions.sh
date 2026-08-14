#!/bin/bash

# JCB Common Functions

clear_screen() {
    clear
}

pause() {
    echo
    read -rp "Press Enter to continue..."
}

print_header() {
    clear_screen
    echo -e "${CYAN}${BOLD}"
    echo "=========================================="
    echo "          JABUS COMMAND BRIDGE"
    echo "=========================================="
    echo -e "${RESET}"
}

success() {
    echo -e "${GREEN}✓${RESET} $@"
}

error() {
    echo -e "${RED}✗${RESET} $@"
}

warning() {
    echo -e "${YELLOW}!${RESET} $@"
}

info() {
    echo -e "${BLUE}i${RESET} $@"
}

info_field() {
    printf "${BLUE}ℹ %-20s${RESET} : %s\n" "$1" "$2"
}

success_field() {
    printf "${GREEN}✓ %-20s${RESET} : %s\n" "$1" "$2"
}

error_field() {
    printf "${RED}✗ %-20s${RESET} : %s\n" "$1" "$2"
}
status_field() {
    local LABEL="$1"
    local VALUE="$2"
    local GOOD="$3"

    if [ "$VALUE" = "$GOOD" ]; then
        success_field "$LABEL" "$VALUE"
    else
        error_field "$LABEL" "$VALUE"
    fi
}
