# Linux Monitoring & Automation
A hands-on Linux administration project focused on disk usage monitoring, Bash scripting, error handling, and automated report generation.

## Project Overview

This project demonstrates practical Linux system administration skills by collecting filesystem usage information, identifying filesystems with high disk utilization, and generating timestamped monitoring reports.

The monitoring script is designed to run independently of the current working directory and includes basic error handling for filesystem data retrieval and report generation.

## Key Features

- Monitor filesystem usage using `df -hP`.
- Identify filesystems with disk utilization at or above 80%.
- Display warning messages for high disk usage.
- Display a success message when all filesystems are below the threshold.
- Generate timestamped monitoring reports.
- Append reports to a persistent report file.
- Resolve project paths dynamically, allowing execution from different directories.
- Handle common errors related to directory creation, file permissions, disk data retrieval, and report generation.

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- Git & GitHub
- Linux Utilities: `df`, `awk`, `tee`, `printf`, `date`, `mkdir`, `touch`

## Project Structure

```text
linux-monitor/
├── README.md
├── reports/
│   └── .gitkeep
└── scripts/
    └── disk-monitoring.sh
```

## Prerequisites

- Linux environment (Ubuntu recommended).
- Bash shell.
- Git installed.

## Getting Started

### Clone the Repository

```bash
git clone https://github.com/aed9476-ar/linux-monitor.git
cd linux-monitor
```

### Make the Script Executable

```bash
chmod +x scripts/disk-monitoring.sh
```

### Run Disk Monitoring

```bash
./scripts/disk-monitoring.sh
```

The script displays filesystem usage and appends a timestamped report to:

```text
reports/health-report.txt
```

## Monitoring Logic

The script retrieves filesystem information using:

```bash
df -hP
```

The output is stored in a shell variable and reused for both report generation and disk usage analysis.

`awk` processes the filesystem usage percentage and identifies filesystems reaching or exceeding the configured 80% threshold.

Example warning:

```text
WARNING: /dev/sdb is using 100%
```

## Error Handling

The script includes checks for:

- Report directory creation failures.
- Report file creation failures.
- Report file write permissions.
- Filesystem usage retrieval failures.
- Report generation and pipeline failures.

## Skills Demonstrated

- Linux System Administration
- Bash Scripting
- Filesystem Monitoring
- Linux Permissions
- Command-Line Automation
- Error Handling
- Git Version Control
- Technical Documentation

## Future Improvements

- Configurable disk usage thresholds.
- CPU and memory monitoring.
- Automated monitoring using Cron.
- Email or notification alerts.
- Automated test cases.

## Author

Ahmed Diab

GitHub: https://github.com/aed9476-ar
