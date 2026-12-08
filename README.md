
# NETDIAG — Network Diagnostic Toolkit

NETDIAG is a lightweight Bash-based network diagnostic toolkit developed for Linux systems.

It provides a simple interactive menu to perform essential network checks, display diagnostic results, and generate timestamped reports.

## Features

- **Network Interfaces:** Display network interfaces and IPv4 addresses.
- **Connectivity Test:** Test internet connectivity using ICMP ping.
- **Routing Table:** Display the system routing table.
- **DNS Resolution:** Resolve domain names using nslookup.
- **Listening Ports:** Display listening TCP and UDP sockets.
- **Interactive Menu:** Navigate between diagnostic functions through a terminal menu.
- **Dependency Checking:** Detect missing system commands before running diagnostics.
- **Status Tracking:** Display SUCCESS or FAILED for each diagnostic.
- **Diagnostic Reports:** Generate timestamped text reports containing diagnostic output and a summary.

## Requirements

- Linux operating system
- Bash
- iproute2 (`ip`, `ss`)
- iputils-ping (`ping`)
- dnsutils (`nslookup`)

## Installation

Clone the repository:

```bash
git clone https://github.com/yassinbaklouti99-sys/NETDIAG.git
```

Navigate into the project directory:

```bash
cd NETDIAG
```

Make the script executable:

```bash
chmod +x netdiag.sh
```

## Usage

Run NETDIAG:

```bash
./netdiag.sh
```

### Main Menu

```text
================================
          NETDIAG
   Network Diagnostic Toolkit
================================

1. Network interfaces and IPv4
2. Internet connectivity test
3. Routing table
4. DNS resolution
5. Listening ports
6. Run all diagnostics and save report
0. Exit
```

Select an option to execute the corresponding diagnostic.

Option 6 runs all diagnostics, displays their results, and generates a timestamped report.

## Diagnostic Reports

Reports are automatically saved in the `reports/` directory.

Each report includes:

- Generation date and time
- Network diagnostic output
- SUCCESS / FAILED status for each test
- Diagnostic summary

Example:

```text
================================
       DIAGNOSTIC SUMMARY
================================
Total tests: 5
Successful:  5
Failed:      0
================================
```

## Project Structure

```text
NETDIAG/
├── netdiag.sh
├── README.md
├── .gitignore
└── reports/
```

Generated diagnostic reports are excluded from Git tracking.

## Technologies

- Bash
- Linux
- Kali Linux
- Networking utilities
- Git and GitHub

## Learning Objectives

This project was developed to practice:

- Linux command-line operations
- Bash scripting and functions
- Network diagnostics
- Error handling
- Command execution and output redirection
- File management and report generation

## Disclaimer

NETDIAG is an educational project intended for basic network diagnostics. It is not a full network monitoring or security auditing solution.

## Author

**Yassin Baklouti**

Networking & Cybersecurity Student

GitHub: https://github.com/yassinbaklouti99-sys
