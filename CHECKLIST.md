# Bash DevOps Automation - Completion Checklist

**Author:** Faith

**Environment:** Ubuntu 24.04.5 LTS on WSL2

## Task 1: Automate Directory and File Creation

- [x] Created directory automation script.
- [x] Created nested directory structures.
- [x] Used mkdir -p, touch and echo.
- [x] Implemented variables and command substitution.
- [x] Created configuration files.
- [x] Implemented timestamp-based log naming.
- [x] Verified idempotent execution.
- [x] Preserved existing files during repeated execution.
- [x] Verified successful exit code.

**Status: COMPLETE**

## Task 2: Build a System Health Monitor

- [x] Created system health monitoring script.
- [x] Collected disk usage using df.
- [x] Collected memory usage using free.
- [x] Collected process information using ps.
- [x] Displayed system uptime.
- [x] Implemented conditional statements.
- [x] Implemented configurable warning thresholds.
- [x] Verified healthy system status.
- [x] Verified warning system status.
- [x] Tested exit codes 0 and 1.

**Status: COMPLETE**

## Task 3: Refactor Using Functions

- [x] Created shared functions.sh library.
- [x] Implemented reusable logging functions.
- [x] Implemented directory creation function.
- [x] Implemented threshold checking function.
- [x] Practised function arguments.
- [x] Implemented local variables.
- [x] Verified variable scoping.
- [x] Sourced external function libraries.
- [x] Refactored directory automation script.
- [x] Refactored system health monitoring script.
- [x] Tested reusable functions.

**Status: COMPLETE**

## Task 4: Implement Input Validation and Safety

- [x] Implemented set -e.
- [x] Implemented set -u.
- [x] Implemented set -o pipefail.
- [x] Validated monitoring thresholds.
- [x] Validated directory names.
- [x] Rejected invalid arguments.
- [x] Rejected absolute paths.
- [x] Rejected directory traversal attempts.
- [x] Rejected symbolic links in the tested case.
- [x] Detected conflicting files.
- [x] Implemented signal trapping.
- [x] Tested SIGINT interruption.
- [x] Tested SIGTERM termination.
- [x] Verified temporary file cleanup.
- [x] Verified normal script completion.
- [x] Tested directory interruption using a controlled script copy.
- [x] Verified recovery using the original script.
- [x] Passed Bash syntax validation.
- [x] Passed final regression testing.

**Status: COMPLETE**

## Task 5: Documentation and Organisation

- [x] Created professional project directory structure.
- [x] Organised Bash scripts.
- [x] Added script comments.
- [x] Created documentation directory.
- [x] Created screenshot directory.
- [x] Configured .gitignore.
- [x] Excluded generated workspaces.
- [x] Created README.md.
- [x] Created project_summary.md.
- [x] Prepared completion checklist.
- [x] Organised screenshot evidence.
- [x] Verified final repository contents.
- [x] Created Git commit.
- [x] Created GitHub repository.
- [x] Pushed project to GitHub.
- [x] Verified final submission.

**Status: IN PROGRESS**

## Final Technical Test Results

| Test | Exit Code | Result |
|---|---|---|
| Successful directory automation | 0 | Passed |
| Healthy system monitoring | 0 | Passed |
| System health warning | 1 | Passed |
| Invalid input rejection | 2 | Passed |
| SIGINT interruption | 130 | Passed |
| SIGTERM termination | 143 | Passed |
| Normal completion | 0 | Passed |
| Interruption recovery | 0 | Passed |

## Final Submission Checklist

- [x] Bash automation scripts.
- [x] README documentation.
- [x] Detailed project summary.
- [x] Completion checklist prepared.
- [x] Screenshot evidence included.
- [x] GitHub repository published.
- [x] Submission verified.

## Project Status

All four technical tasks have been successfully implemented and tested.

Final repository organisation, GitHub publication and repository verification have been successfully completed.

**Author:** Faith

**Date:** December 2026
