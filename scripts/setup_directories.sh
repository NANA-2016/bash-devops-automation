#!/bin/bash

# Project: Bash DevOps Automation
# Author: Faith
# Task 4: Defensive Directory Automation

set -euo pipefail

# Locate project and function library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

source "$SCRIPT_DIR/functions.sh" || exit 2

# Initialize temporary file variable
TEMP_FILE=""

# Remove temporary files on exit
cleanup() {
    if [[ -n "$TEMP_FILE" && -f "$TEMP_FILE" ]]; then
        rm -f -- "$TEMP_FILE"
        log_info "Temporary file cleaned up."
    fi
}

# Handle interruptions
handle_interrupt() {
    log_warning "Script interrupted."
    exit 130
}

handle_termination() {
    log_warning "Termination signal received."
    exit 143
}

# Register signal handlers
trap cleanup EXIT
trap handle_interrupt INT
trap handle_termination TERM

# Validate argument count
if [[ "$#" -gt 1 ]]; then
    log_error "Usage: $0 [directory_name]"
    exit 2
fi

# Accept a directory name or use the default
DIR_NAME="${1-workspace}"

# Validate the directory name
if ! [[ "$DIR_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    log_error "Invalid directory name."
    log_error "Use letters, numbers, underscores or hyphens."
    exit 2
fi

# Define workspace path
BASE_DIR="$PROJECT_DIR/$DIR_NAME"

# Reject symbolic links and conflicting files
for path in "$BASE_DIR" \
    "$BASE_DIR/logs" \
    "$BASE_DIR/config" \
    "$BASE_DIR/backups" \
    "$BASE_DIR/reports"; do

    if [[ -L "$path" ]]; then
        log_error "Symbolic links are not allowed: $path"
        exit 2
    fi

    if [[ -e "$path" && ! -d "$path" ]]; then
        log_error "Path is not a directory: $path"
        exit 2
    fi
done

TIMESTAMP=$(date +%Y-%m-%d)

log_info "Starting defensive directory automation"

# Create directory structure
create_directory "$BASE_DIR/logs"
create_directory "$BASE_DIR/config"
create_directory "$BASE_DIR/backups"
create_directory "$BASE_DIR/reports"

# Define file locations
CONFIG_FILE="$BASE_DIR/config/settings.conf"
LOG_FILE="$BASE_DIR/logs/setup_$TIMESTAMP.log"

# Reject unsafe file destinations
for file in "$CONFIG_FILE" "$LOG_FILE"; do
    if [[ -L "$file" ]] ||
       [[ -e "$file" && ! -f "$file" ]]; then
        log_error "Invalid file destination: $file"
        exit 2
    fi
done

# Create configuration safely
if [[ ! -f "$CONFIG_FILE" ]]; then
    TEMP_FILE=$(mktemp "$BASE_DIR/config/.settings.XXXXXX")

    echo "ENVIRONMENT=development" > "$TEMP_FILE"

    mv -- "$TEMP_FILE" "$CONFIG_FILE"
    TEMP_FILE=""

    log_info "Configuration file created."
else
    log_info "Configuration file already exists."
fi

# Create daily log safely
if [[ ! -f "$LOG_FILE" ]]; then
    TEMP_FILE=$(mktemp "$BASE_DIR/logs/.setup.XXXXXX")

    echo "Workspace created on $(date)" > "$TEMP_FILE"

    mv -- "$TEMP_FILE" "$LOG_FILE"
    TEMP_FILE=""

    log_info "Log file created."
else
    log_info "Today's log file already exists."
fi

log_info "Directory setup completed successfully."
log_info "Workspace location: $BASE_DIR"

exit 0
