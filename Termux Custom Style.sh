# Termux Custom Style
# File: ~/.bashrc or ~/.bash_profile
export PS1='\[\033[1;36m\]┌─(\[\033[1;34m\]𝔈𝔫𝔈𝔵\[\033[1;33m\]〶\[\033[1;32m\]TERMUX\[\033[1;36m\])─[\[\033[1;33m\]$(pwd)\[\033[1;36m\]]\n\[\033[1;36m\]└────‣\[\033[1;32m\]＄\[\033[0m\] '

# Alias untuk command yang sering digunakan
alias ls='ls --color=auto'
alias ll='ls -la --color=auto'
alias grep='grep --color=auto'


#!/bin/bash

# Tampilkan banner waktu dengan ASCII dan info sistem gaya custom
show_time_banner() {
    current_time=$(date +"%H:%M")
    current_date=$(date +"%A, %d %B %Y")

    # Warna ANSI
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    PURPLE='\033[0;35m'
    CYAN='\033[0;36m'
    WHITE='\033[1;37m'
    BOLD='\033[1m'
    NC='\033[0m'

    get_ascii_digit() {
        case $1 in
            0) echo -e "██████╗ \n██╔══██╗\n██║  ██║\n██║  ██║\n██████╔╝\n╚═════╝ " ;;
            1) echo -e " ██╗\n███║\n╚██║\n ██║\n ██║\n ╚═╝" ;;
            2) echo -e "██████╗ \n╚════██╗\n █████╔╝\n██╔═══╝ \n███████╗\n╚══════╝" ;;
            3) echo -e "██████╗ \n╚════██╗\n █████╔╝\n ╚═══██╗\n██████╔╝\n╚═════╝ " ;;
            4) echo -e "██╗  ██╗\n██║  ██║\n███████║\n╚════██║\n     ██║\n     ╚═╝" ;;
            5) echo -e "███████╗\n██╔════╝\n███████╗\n╚════██║\n███████║\n╚══════╝" ;;
            6) echo -e " ██████╗ \n██╔════╝ \n███████╗ \n██╔═══██╗\n╚██████╔╝\n ╚═════╝ " ;;
            7) echo -e "███████╗\n╚════██║\n    ██╔╝\n   ██╔╝ \n   ██║  \n   ╚═╝  " ;;
            8) echo -e " █████╗ \n██╔══██╗\n╚█████╔╝\n██╔══██╗\n╚█████╔╝\n ╚════╝ " ;;
            9) echo -e " █████╗ \n██╔══██╗\n╚██████║\n ╚═══██║\n █████╔╝\n ╚════╝ " ;;
            :) echo -e "   \n██╗\n╚═╝\n██╗\n╚═╝\n   " ;;
        esac
    }

    combine_horizontally() {
        local time_string="$1"
        local -a lines
        for i in {0..5}; do lines[$i]=""; done

        for ((j=0; j<${#time_string}; j++)); do
            char=${time_string:$j:1}
            readarray -t ascii <<< "$(get_ascii_digit $char)"
            for i in {0..5}; do
                lines[$i]+="${ascii[$i]}  "
            done
        done

        for i in {0..5}; do
            echo -e "${YELLOW}${BOLD}${lines[$i]}${NC}"
        done
    }

    # Ambil info sistem
    OS="Android $(getprop ro.build.version.release) $(uname -m)"
    HOST=$(getprop ro.product.manufacturer)$(echo -n " ")$(getprop ro.product.model)
    KERNEL=$(uname -r | cut -d'-' -f1-3)
    UPTIME=$(uptime | awk -F'(up |,)' '{print $2}' | sed 's/^[ \t]*//')
    PKG_COUNT=$(dpkg --get-selections 2>/dev/null | wc -l)
    PKG_ALT=$(pkg list-installed 2>/dev/null | wc -l)
    SHELL_NAME=$(basename "$SHELL")
    SHELL_VER=$("$SHELL_NAME" --version 2>/dev/null | head -n1 | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
    CPU=$(grep -m1 'model name' /proc/cpuinfo | cut -d':' -f2 | xargs)
    CORES=$(grep -c '^processor' /proc/cpuinfo)
    CPU_FREQ=$(awk -F: '/cpu MHz/ {printf "%.0f\n", $2; exit}' /proc/cpuinfo)
    [ -z "$CPU_FREQ" ] && CPU_FREQ="?"
    CPU_INFO="${CPU:-Unisoc T612} (${CORES}) @ $(awk '/cpu MHz/ {printf "%.3f", $4/1000}' /proc/cpuinfo | head -n1)GHz"

    MEM_TOTAL=$(grep MemTotal /proc/meminfo | awk '{printf "%.0f", $2/1024}')
    MEM_FREE=$(grep MemAvailable /proc/meminfo | awk '{printf "%.0f", $2/1024}')
    MEM_INFO="${MEM_FREE}MiB / ${MEM_TOTAL}MiB"

    # Tampilkan output
    combine_horizontally "$current_time"
    echo -e "${GREEN}${BOLD}📅 $current_date${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}OS: ${WHITE}$OS${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Host: ${WHITE}$HOST${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Kernel: ${WHITE}$KERNEL${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Uptime: ${WHITE}$UPTIME${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Packages: ${WHITE}$PKG_COUNT (dpkg), $PKG_ALT (pkg)${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Shell: ${WHITE}$SHELL_NAME ${SHELL_VER}${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}CPU: ${WHITE}$CPU_INFO${NC}"
    echo -e "[${GREEN}+${NC}] ${GREEN}Memory: ${WHITE}$MEM_INFO${NC}"
    echo ""
}

# Jalankan fungsi
show_time_banner