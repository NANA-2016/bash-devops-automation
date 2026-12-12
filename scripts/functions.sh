#!/bin/bash

# Project: Bash DevOps Automation
# Author: Faith
# Task 3: Reusable Function Library

# Display informational messages
log_info() {
    local message="$1"
    echo "[INFO] $(date '+%Y-%m-%d %H:%M:%S') - $message"
}

# Display warning messages
log_warning() {
    local message="$1"
    echo "[WARNING] $message"
}

# Display error messages
log_error() {
    local message="$1"
    echo "[ERROR] $message" >&2
}

# Create directories safely
create_directory() {
    local directory="$1"

    if [ -d "$directory" ]; then
        log_info "Directory already exists: $directory"
    else
        if mkdir -p -- "$directory"; then
            log_info "Directory created: $directory"
        else
            log_error "Unable to create directory: $directory"
            return 1
        fi
    fi

    return 0
}

# Compare resource usage against a threshold
check_threshold() {
    local resource="$1"
    local usage="$2"
    local threshold="$3"

    if [ "$usage" -ge "$threshold" ]; then
        log_warning "$resource usage is too high: ${usage}%"
        return 1
    else
        log_info "$resource usage is normal: ${usage}%"
        return 0
    fi
}
