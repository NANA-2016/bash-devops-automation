# Bash DevOps Automation - Project Summary

## Author
Faith

## Project Environment

- Operating System: Ubuntu 24.04.5 LTS
- Platform: WSL2
- Bash Version: 5.2.21
- Git Version: 2.43.0

## Project Purpose

The purpose of this project was to transition from manual Linux commands to reusable, modular and defensive Bash automation scripts.

## Task 1: Directory and File Automation

Developed setup_directories.sh to automate the creation of directories, configuration files and timestamped log files.

Conditional checks and mkdir -p enabled idempotent execution and preserved existing files.

Result: Successfully demonstrated directory automation and idempotency.

## Task 2: System Health Monitoring

Developed system_health.sh using df, free, ps and uptime to collect system resource information.

Implemented configurable thresholds and conditional statements to identify resource usage warnings.

Result: Successfully verified healthy and warning conditions using exit codes 0 and 1.

## Task 3: Modular Programming

Created functions.sh as a shared function library containing reusable logging, directory creation and threshold checking functions.

Practised function arguments, local variables, return codes and sourcing external libraries.

Result: Reduced code duplication and improved maintainability.

## Task 4: Defensive Scripting

Implemented the following safety techniques:

- Bash strict mode: set -euo pipefail
- Input validation
- Directory name validation
- Symbolic link rejection
- Conflicting file protection
- Signal trapping
- Temporary file cleanup
- Interruption recovery

Invalid inputs were rejected with exit code 2.

SIGINT and SIGTERM handling were demonstrated using exit codes 130 and 143 respectively.

Directory interruption was tested using a temporary script copy with an inserted delay. The original script successfully recovered the interrupted workspace.

## Task 5: Repository Organisation

Organised the project into dedicated directories for scripts, documentation and screenshot evidence.

Configured .gitignore to exclude generated workspaces, runtime logs and temporary files.

Created README documentation explaining project features, usage and testing results.

## Challenges and Solutions

- Duplicate script content: Corrected duplicated code and verified script structure using grep.
- Variable scoping: Learned to use local variables inside functions.
- Signal handling: Tested normal completion and interruptions separately.
- Documentation errors: Identified empty files using wc and file size checks.

## Final Technical Results

- All four Bash scripts passed syntax validation.
- Directory automation passed regression testing.
- System health monitoring passed regression testing.
- Invalid inputs were successfully rejected.
- Signal handling and cleanup were verified.
- Interruption recovery was successful.

## Sample System Health Results

| Metric | Result |
|---|---|
| Disk usage | 1% |
| Memory usage | 7% |
| Process count | 58 |
| System uptime | 4 hours, 51 minutes |
| System status | HEALTHY |
| Exit code | 0 |

## Limitations

The project was tested in a trusted local WSL2 environment. Its defensive checks are not a complete security sandbox.

Automated testing frameworks and CI/CD pipelines remain future improvements.

## Learning Outcomes

This project provided practical experience in Linux administration, Bash scripting, modular programming, system monitoring, input validation, error handling, idempotency and version control.

## Conclusion

The technical objectives of the Bash DevOps Automation project were successfully achieved.

The project provides a foundation for further learning in infrastructure automation, Infrastructure as Code and CI/CD pipelines.

Author: Faith

December 2026
