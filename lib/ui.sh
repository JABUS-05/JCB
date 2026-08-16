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

    local WIDTH
    local LINE

    WIDTH=$(tput cols 2>/dev/null || echo 80)

    if [[ "$WIDTH" -lt 60 ]]; then
        WIDTH=80
    fi

    LINE=$(printf '─%.0s' $(seq 1 "$WIDTH"))

    echo "$LINE"

}

teacher_panel() {

    local TITLE="$1"
    local WIDTH
    local LINE

    WIDTH=$(tput cols 2>/dev/null || echo 80)

    if [[ "$WIDTH" -lt 60 ]]; then
        WIDTH=80
    fi

    LINE=$(printf '═%.0s' $(seq 1 "$WIDTH"))

    echo
    echo -e "${CYAN}${BOLD}"
    echo "$LINE"

    printf "%*s%s\n" \
        $(( (WIDTH + ${#TITLE}) / 2 )) \
        "" \
        "$TITLE"

    echo "$LINE"
    echo -e "${RESET}"

}

teacher_section() {

    local TITLE="$1"

    echo
    echo -e "${YELLOW}${BOLD}$TITLE${RESET}"
    echo

}
