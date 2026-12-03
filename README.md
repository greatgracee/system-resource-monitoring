
# Linux System Resource Monitoring

## Project Overview

This project is a Bash-based System Resource Monitoring tool developed to monitor and display the state of important system resources in a Linux environment.

The script provides information about CPU usage, RAM utilization, disk storage, and network traffic.

The purpose of this project is to demonstrate practical Linux command-line skills, Bash scripting, system administration, and Git/GitHub version control.

## Project Objectives

- Monitor CPU utilization.
- Check RAM usage and availability.
- Monitor disk storage capacity and usage.
- Display network data received and transmitted.
- Automate resource monitoring using a Bash script.
- Practise using Git and GitHub from the Linux command line.

## System Resources Monitored

### 1. CPU (Central Processing Unit)

The CPU section measures processor utilization by comparing system statistics over a one-second interval.

It displays CPU usage as a percentage.

Linux resource file used:
`/proc/stat`

### 2. RAM (Random Access Memory)

The RAM section displays memory information, including:

- Total memory
- Used memory
- Free memory
- Available memory

Linux command used:
`free -h`

### 3. STORAGE (DISK)

The disk section displays storage information, including:

- Total disk capacity
- Used storage
- Available storage
- Percentage of disk space used

Linux command used:
`df -h -x tmpfs -x devtmpfs`

### 4. NETWORK

The network section monitors data received and transmitted through network interfaces.

It displays:
- Total data received (RX)
- Total data sent (TX)

Linux resource file used:
`/proc/net/dev`

Note: Network figures represent cumulative traffic counters since the network interfaces started, not real-time network speed.

## Tools and Technologies Used

- Linux (Ubuntu on WSL 2)
- Bash Shell Scripting
- Git
- GitHub
- Nano Text Editor
- Linux command-line utilities

## Linux Commands Used

| Command | Purpose |
|---------|---------|
| `top` | Monitor CPU and running processes |
| `free -h` | Display RAM usage |
| `df -h` | Display disk storage usage |
| `ip -s link` | Display network interface statistics |
| `mkdir` | Create directories |
| `cd` | Navigate between directories |
| `pwd` | Display current working directory |
| `ls -l` | List files and permissions |
| `nano` | Create and edit files |
| `chmod +x` | Make a script executable |
| `git init` | Initialize a Git repository |
| `git add` | Stage files for tracking |
| `git commit` | Save changes in Git |
| `git push` | Upload changes to GitHub |

## How to Run the Script

### Step 1: Clone the Repository

```bash
git clone https://github.com/greatgracee/system-resource-monitoring.git
```

### Step 2: Enter the Project Directory

```bash
cd system-resource-monitoring
```

### Step 3: Give the Script Execution Permission

```bash
chmod +x system_monitor.sh
```

### Step 4: Execute the Script

```bash
./system_monitor.sh
```

## Expected Output

When executed, the script displays four resource monitoring sections:

1. CPU Usage
2. Memory (RAM) Usage
3. Storage (Disk) Usage
4. Network Traffic

The script concludes with a monitoring completion message.

## Project Structure

```text
system-resource-monitoring/
│
├── README.md
│
└── system_monitor.sh
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Navigating the Linux terminal.
- Understanding Linux system resources.
- Monitoring CPU, RAM, disk, and network performance.
- Writing and executing Bash scripts.
- Working with Linux system files.
- Using Git for version control.
- Publishing projects to GitHub from the Linux command line.

## Author

**Grace Ige**

GitHub: https://github.com/greatgracee

## Project Repository

https://github.com/greatgracee/system-resource-monitoring
# system-resource-monitoring
Linux Bash System Resource Monitoring
