#!/bin/bash

# Project: Bash DevOps Automation
# Author: Faith
# Task 4: Signal Handling and Cleanup Demonstration

set -euo pipefail

# Load the shared function library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/functions.sh"

# Initialize temporary file variable
TEMP_FILE=""

# Define cleanup function
cleanup() {
    if [[ -n "$TEMP_FILE" && -f "$TEMP_FILE" ]]; then
        rm -f -- "$TEMP_FILE"
        log_info "Temporary file cleaned up: $TEMP_FILE"
    fi
}

# Handle Ctrl+C interruption
handle_interrupt() {
    log_warning "Script interrupted by user."
    exit 130
}

# Handle termination signal
handle_termination() {
    log_warning "Termination signal received."
    exit 143
}

# Register signal handlers
trap cleanup EXIT
trap handle_interrupt INT
trap handle_termination TERM

# Create a temporary file
TEMP_FILE=$(mktemp /tmp/bash-devops-test.XXXXXX)

echo "Temporary automation data" > "$TEMP_FILE"

log_info "Temporary file created: $TEMP_FILE"
log_info "Process ID: $$"
log_info "Simulating a long-running automation task."
log_info "Waiting for task completion."

# Simulate a long-running task
sleep 1

log_info "Task completed successfully."

exit 0
