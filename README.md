# Linux Monitoring & Automation

A hands-on Linux project focused on system monitoring, disk usage analysis, Bash scripting, and basic automation.

## Project Overview

This project demonstrates practical Linux administration skills through Bash scripts that monitor disk usage, identify storage capacity warnings, and generate system monitoring reports.

## Features

- Monitor filesystem disk usage using `df`.
- Display disk utilization in a human-readable format.
- Detect filesystems with disk usage at or above 80%.
- Display warning messages for high disk utilization.
- Practice Bash scripting and Linux command-line operations.

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Git & GitHub
- Linux Utilities: `df`, `awk`, `echo`

## Project Structure

```text
linux-monitor/
├── README.md
├── reports/
│   └── health-report.txt
└── scripts/
    ├── disk-monitoring.sh
    └── test.sh
```

## Getting Started

### Prerequisites

- Linux environment (Ubuntu recommended).
- Bash shell.
- Git installed.

### Clone the Repository

```bash
git clone https://github.com/aed9476-ar/linux-monitor.git
cd linux-monitor
```

### Make Scripts Executable

```bash
chmod +x scripts/*.sh
```

### Run Disk Monitoring

```bash
./scripts/disk-monitoring.sh
```

### Run Test Script

```bash
./scripts/test.sh
```

## Monitoring Logic

The disk monitoring script uses `df -h` to retrieve filesystem usage and `awk` to identify filesystems reaching the 80% usage threshold.

Example warning:

```text
WARNING: /dev/sda1 is using 85%
```

*Example output is illustrative.*

## Skills Demonstrated

- Linux System Administration
- Bash Scripting
- Disk Space Monitoring
- Command-Line Automation
- Git Version Control
- Project Documentation

## Future Improvements

- Configurable disk usage thresholds.
- Timestamped monitoring reports.
- Automated log generation.
- System resource monitoring (CPU and Memory).
- Scheduled monitoring using Cron.
- Improved error handling and exit codes.

## Author

Ahmed Diab

GitHub: https://github.com/aed9476-ar

