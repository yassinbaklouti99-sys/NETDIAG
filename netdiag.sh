
#!/bin/bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# ==============================
# NETDIAG - Network Diagnostic Toolkit
# ==============================
passed=0
failed=0
check_command() {
    if ! command -v "$1" >/dev/null 2>&1; then
        echo "[-] Error: $1 is not installed."
        return 1
    fi

    return 0
}
run_check() {
    local name="$1"
    local function="$2"

    echo ""
    echo "================================"
    echo "[+] Running: $name"
    echo "================================"

    if "$function"; then
        echo "[+] $name: SUCCESS"
        ((passed++))
    else
        echo "[-] $name: FAILED"
        ((failed++))
    fi
}
interfaces() {
    echo ""
    echo "[+] Network interfaces and IPv4 addresses:"

    if ! check_command ip; then
        return 1
    fi

    ip -br -4 addr
}

connectivity() {
    echo ""
    echo "[+] Internet connectivity test:"

    if ! check_command ping; then
        return 1
    fi

    ping -c 4 1.1.1.1
}

routing() {
    echo ""
    echo "[+] Routing table:"

    if ! check_command ip; then
        return 1
    fi

    ip route
}

dns_test() {
    echo ""
    echo "[+] DNS resolution test:"

    if ! check_command nslookup; then
        return 1
    fi

    nslookup google.com
}

listening_ports() {
    echo ""
    echo "[+] Listening network ports:"

    if ! check_command ss; then
        return 1
    fi

    ss -tuln
}
all_diagnostics() {
    run_check "Network interfaces" interfaces
    run_check "Connectivity test" connectivity
    run_check "Routing table" routing
    run_check "DNS resolution" dns_test
    run_check "Listening ports" listening_ports
}

pause() {
    echo ""
    read -r -p "Press Enter to return to the menu..."
}
show_summary() {
    echo ""
    echo "================================"
    echo "       DIAGNOSTIC SUMMARY"
    echo "================================"
    echo "Total tests: $((passed + failed))"
    echo "Successful:  $passed"
    echo "Failed:      $failed"
    echo "================================"
}

generate_report() {
    passed=0
    failed=0


    local report_file="$SCRIPT_DIR/reports/netdiag_report_$(date +%Y%m%d_%H%M%S).txt"

    {
        echo "================================"
        echo "         NETDIAG REPORT"
        echo "================================"
        echo "Generated: $(date)"
        echo ""

        all_diagnostics
        show_summary

    } 2>&1 | tee "$report_file"

    echo ""
    echo "[+] Report saved to: $report_file"
}


# ==============================
# MAIN MENU
# ==============================

while true
do
    echo ""
    echo "================================"
    echo "          NETDIAG"
    echo "   Network Diagnostic Toolkit"
    echo "================================"
    echo ""
    echo "1. Network interfaces and IPv4"
    echo "2. Internet connectivity test"
    echo "3. Routing table"
    echo "4. DNS resolution"
    echo "5. Listening ports"
    echo "6. Run all diagnostics and save report"
    echo "0. Exit"
    echo ""

    read -r -p "Choose an option: " choice

    case $choice in

	1)
    	   run_check "Network interfaces" interfaces
    	   pause
   	   ;;
        2)
   	   run_check "Connectivity test" connectivity
    	   pause
    	   ;;
	3)
    	   run_check "Routing table" routing
    	   pause
   	   ;;
	4)
    	   run_check "DNS resolution" dns_test
    	   pause
    	   ;;
	5)
    	   run_check "Listening ports" listening_ports
    	   pause
    	   ;;
        6)
            generate_report
            pause
            ;;
        0)
            echo "Exiting NETDIAG. Goodbye!"
            break
            ;;
        *)
    	    echo ""
    	    echo "[-] Invalid input: '$choice'"
    	    echo "[!] Please enter a number between 0 and 6."
    	    pause
   	    ;;
    esac
done

