#!/bin/bash

# Project: Bash DevOps Automation
# Author: Faith
# Task 4: Defensive System Health Monitoring

# Enable Bash strict mode
set -euo pipefail

# Locate and load the shared function library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || exit 2
source "$SCRIPT_DIR/functions.sh" || exit 2

# Reject unexpected arguments
if [ "$#" -gt 2 ]; then
    log_error "Usage: $0 [disk_threshold] [memory_threshold]"
    exit 2
fi

# Accept arguments or use default thresholds
DISK_THRESHOLD="${1-80}"
MEMORY_THRESHOLD="${2-80}"
STATUS=0

# Validate threshold values
validate_threshold() {
    local value="$1"
    local resource="$2"

    if ! [[ "$value" =~ ^([1-9][0-9]?|100)$ ]]; then
        log_error "$resource threshold must be an integer between 1 and 100."
        return 1
    fi

    return 0
}

# Validate user inputs before monitoring
validate_threshold "$DISK_THRESHOLD" "Disk" || exit 2
validate_threshold "$MEMORY_THRESHOLD" "Memory" || exit 2

# Display monitoring header
echo "================================"
echo "      SYSTEM HEALTH MONITOR"
echo "================================"

log_info "Starting system health checks"
log_info "Disk threshold: ${DISK_THRESHOLD}%"
log_info "Memory threshold: ${MEMORY_THRESHOLD}%"

# Collect disk usage safely
if ! DISK_USAGE=$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}'); then
    log_error "Failed to collect disk usage."
    exit 2
fi

# Collect memory usage safely
if ! MEMORY_USAGE=$(free | awk '/^Mem:/ {printf "%d", ($2-$7)/$2*100}'); then
    log_error "Failed to collect memory usage."
    exit 2
fi

# Collect process information safely
if ! PROCESS_COUNT=$(ps -e --no-headers | wc -l); then
    log_error "Failed to collect process information."
    exit 2
fi

# Collect system uptime safely
if ! SYSTEM_UPTIME=$(uptime -p); then
    log_error "Failed to collect system uptime."
    exit 2
fi

# Validate collected metrics
if ! [[ "$DISK_USAGE" =~ ^[0-9]+$ ]] ||
   ! [[ "$MEMORY_USAGE" =~ ^[0-9]+$ ]]; then
    log_error "Invalid system metrics."
    exit 2
fi

# Check resource thresholds
if ! check_threshold "Disk" "$DISK_USAGE" "$DISK_THRESHOLD"; then
    STATUS=1
fi

if ! check_threshold "Memory" "$MEMORY_USAGE" "$MEMORY_THRESHOLD"; then
    STATUS=1
fi

# Display additional information
log_info "Running Processes: $PROCESS_COUNT"
log_info "System Uptime: $SYSTEM_UPTIME"

echo "================================"

# Report overall system status
if [ "$STATUS" -eq 0 ]; then
    log_info "SYSTEM STATUS: HEALTHY"
else
    log_warning "SYSTEM STATUS: WARNING"
fi

echo "================================"

exit "$STATUS"
