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

print_success() {
    echo -e "${GREEN}[+] $1${RESET}"
}

print_warning() {
    echo -e "${YELLOW}[!] $1${RESET}"
}

print_error() {
    echo -e "${RED}[-] $1${RESET}"
}

print_info() {
    echo -e "${BLUE}[i] $1${RESET}"
}
