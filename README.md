# Automated Ping Sweeper

A lightweight Bash script for rapid local network host discovery. It scans all 254 addresses in a `/24` subnet in parallel using ICMP echo requests and outputs only live hosts.

## Concepts Practiced
- **ICMP & Subnetting:** Discovering active hosts across a `/24` IPv4 range.
- **Bash Scripting:** Loops, command-line arguments (`$1`), exit codes, and output redirection (`/dev/null`).
- **Concurrency:** Using background subshells (`&`) and `wait` to reduce scan time from ~4 minutes to ~1 second.

## Usage

Make the script executable:
```bash
chmod +x sweeper.sh
