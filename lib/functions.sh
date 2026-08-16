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
teacher_interface_explanation() {
    local INTERFACE="$1"

    echo
    section "Teacher Explanation"

    info "Interface: $INTERFACE"
    echo

    if [[ "$INTERFACE" == wl* ]]; then
        echo "  This is a wireless network interface."
        echo
        echo "  Linux uses predictable interface names to"
        echo "  identify network adapters."
        echo
        echo "  'wl'  → Wireless LAN"
        echo "  The remaining characters identify the"
        echo "  interface according to the system's hardware"
        echo "  and naming scheme."
        echo
        echo "  In simple terms:"
        echo "  This is the Wi-Fi network adapter JCB is"
        echo "  currently using."
        echo
        echo "  Why it matters:"
        echo "  If this interface is DOWN or disconnected,"
        echo "  the computer may not be able to communicate"
        echo "  with the network."
    elif [[ "$INTERFACE" == en* ]]; then
        echo "  This is an Ethernet network interface."
        echo
        echo "  'en' indicates an Ethernet interface."
        echo
        echo "  In simple terms:"
        echo "  This is a wired network adapter."
        echo
        echo "  Why it matters:"
        echo "  Its link state determines whether the"
        echo "  computer has a physical Ethernet connection."
    else
        echo "  JCB detected a network interface named:"
        echo "  $INTERFACE"
        echo
        echo "  Its naming scheme is system-dependent."
    fi
}
teacher_gateway_explanation() {
    local GATEWAY="$1"

    echo
    section "Teacher Explanation"

    info "Default Gateway: $GATEWAY"
    echo

    echo "  The default gateway is the network device"
    echo "  your computer uses to reach other networks."
    echo
    echo "  In most LANs, this is usually a router or"
    echo "  Layer 3 switch."
    echo
    echo "  Think of it as:"
    echo
    echo "      Your PC"
    echo "        │"
    echo "        ▼"
    echo "    Default Gateway"
    echo "        │"
    echo "        ▼"
    echo "   Other Networks"
    echo
    echo "  Why it matters:"
    echo "  Your computer can communicate with devices"
    echo "  on its local network without leaving the LAN."
    echo
    echo "  But when the destination is outside the local"
    echo "  network, the packet normally needs a gateway"
    echo "  to forward it."
}
teacher_ipv4_explanation() {

    local IPV4="$1"

    local IP_ADDRESS="${IPV4%/*}"
    local PREFIX="${IPV4#*/}"

    local MASK="Unknown"

    case "$PREFIX" in
        8)  MASK="255.0.0.0" ;;
        16) MASK="255.255.0.0" ;;
        24) MASK="255.255.255.0" ;;
        25) MASK="255.255.255.128" ;;
        26) MASK="255.255.255.192" ;;
        27) MASK="255.255.255.224" ;;
        28) MASK="255.255.255.240" ;;
        29) MASK="255.255.255.248" ;;
        30) MASK="255.255.255.252" ;;
    esac

    teacher_panel "TEACHER MODE"

    teacher_section "IPv4 ADDRESS"

    echo "Address       : $IP_ADDRESS"
    echo "Prefix        : /$PREFIX"
    echo "Subnet Mask   : $MASK"

    teacher_section "WHAT IS IT?"

    echo "The IP address identifies this device on the network."

    teacher_section "WHAT DOES /$PREFIX MEAN?"

    echo "The first $PREFIX bits represent the network portion"
    echo "of the IPv4 address."

    teacher_section "WHY DOES IT MATTER?"

    echo "The IP address and subnet mask help the host determine"
    echo "whether a destination is on the local network or must"
    echo "be reached through the default gateway."

    divider
}
