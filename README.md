# Bash DevOps Automation

## Project Overview

A practical Bash scripting project demonstrating Linux
automation, system monitoring, modular programming,
idempotency and defensive scripting.

Developed and tested using Ubuntu on WSL2.

## Technologies Used

- Ubuntu 24.04.5 LTS
- GNU Bash 5.2.21
- Git 2.43.0
- Windows Subsystem for Linux (WSL2)

## Project Scripts

| Script | Purpose |
|--------|---------|
| setup_directories.sh | Automates directory and file creation |
| system_health.sh | Monitors disk, memory and processes |
| functions.sh | Provides reusable Bash functions |
| test_signal_handling.sh | Demonstrates signal trapping and cleanup |

## Features

- Automated directory and file creation.
- Timestamped log files.
- Idempotent script execution.
- Configurable system monitoring thresholds.
- Reusable functions and local variables.
- Bash strict mode.
- Input and path validation.
- Symbolic link rejection.
- Conflicting file protection.
- Signal trapping and temporary file cleanup.
- Recovery after interrupted execution.

## Usage

Run the following commands from the project root.

### Directory Automation

    ./scripts/setup_directories.sh

Create a custom workspace:

    ./scripts/setup_directories.sh demo_workspace

### System Health Monitoring

    ./scripts/system_health.sh

Use custom thresholds:

    ./scripts/system_health.sh 90 85

Test warning conditions:

    ./scripts/system_health.sh 1 1

Test invalid input:

    ./scripts/system_health.sh abc 80

### Signal Handling

    ./scripts/test_signal_handling.sh

## Defensive Programming

The executable scripts implement:

    set -euo pipefail

Additional protections include input validation,
error handling, signal traps and temporary file cleanup.

These protections are intended for a trusted local
environment, not a complete security sandbox.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Successful execution |
| 1 | Monitoring warning or general failure |
| 2 | Invalid input or handled monitoring error |
| 130 | SIGINT interruption |
| 143 | SIGTERM termination |

## Testing Results

| Test | Result |
|------|--------|
| Bash syntax validation | Passed |
| Directory creation | Passed |
| Idempotency | Passed |
| System health monitoring | Passed |
| Custom thresholds | Passed |
| Invalid input rejection | Passed |
| Directory traversal rejection | Passed |
| Symbolic link rejection | Passed |
| Conflicting file protection | Passed |
| Signal handling | Passed |
| Temporary file cleanup | Passed |
| Interruption recovery | Passed |
| Regression testing | Passed |

Directory interruption was tested using a temporary
copy of the script with an inserted delay. Recovery
was verified using the original script.

## Sample System Health Results

| Metric | Result |
|--------|--------|
| Disk usage | 1% |
| Memory usage | 7% |
| Process count | 58 |
| System uptime | 4 hours, 51 minutes |
| System status | HEALTHY |
| Exit code | 0 |

Results were recorded during testing in WSL2.

## Repository Organisation

- scripts/ - Bash automation scripts
- docs/ - Detailed project documentation
- screenshots/ - Testing and implementation evidence
- README.md - Project overview and usage
- CHECKLIST.md - Project completion checklist
- .gitignore - Excluded runtime and temporary files

## Learning Outcomes

This project developed practical skills in Bash
scripting, Linux administration, system monitoring,
modular programming, defensive automation and
version control.

These skills provide a foundation for Infrastructure
as Code and CI/CD automation.

## Future Improvements

- ShellCheck integration.
- Automated testing with Bats.
- Scheduled health monitoring.
- GitHub Actions integration.

## Author

Faith

DevOps Learning Project - December 2026


## Screenshot Evidence

The following screenshots demonstrate the implementation,
execution, testing and validation of this project.

### 1. Directory Automation and Validation

Demonstrates automated directory creation, idempotency
and invalid input rejection.

![Directory Automation](screenshots/13_directory_validation.png)

### 2. System Health Monitoring

Demonstrates system resource monitoring and warning
detection.

![Health Warning](screenshots/07_health_warning.png)

### 3. Modular Bash Functions

Demonstrates reusable functions, threshold checking
and function integration.

![Shared Functions](screenshots/09_shared_function_integration.png)

### 4. Defensive Bash Scripting

Demonstrates Bash strict mode and error handling.

![Strict Mode](screenshots/11_strict_mode_tests.png)

### 5. Signal Handling and Recovery

Demonstrates interruption handling, temporary file
cleanup and successful workspace recovery.

![Interruption Recovery](screenshots/19_interruption_recovery.png)

### 6. Final Script Validation

Demonstrates syntax validation and successful execution
of the automation scripts.

![Final Validation](screenshots/18_final_script_validation.png)

### Complete Screenshot Collection

All 23 implementation and testing screenshots are
available in the [screenshots directory](screenshots/).
