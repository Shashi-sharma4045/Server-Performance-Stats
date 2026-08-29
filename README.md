# Server Performance Stats

A simple Bash script to analyze and display basic server performance statistics on any Linux machine. This script is lightweight and relies only on standard built-in Linux utilities.

This project is a solution for the [Server Stats Project](https://roadmap.sh/projects/server-stats) from roadmap.sh.

## Features

This script provides an overview of the following metrics:
- **Total CPU Usage:** Calculates total CPU load based on idle CPU time.
- **Total Memory Usage:** Displays Total, Used, and Free memory, including percentage values.
- **Total Disk Usage:** Summarizes the disk space (Total, Used, and Free) across all physical partitions.
- **Top 5 Processes by CPU Usage:** Lists the 5 processes currently consuming the most CPU power.
- **Top 5 Processes by Memory Usage:** Lists the 5 processes currently consuming the most RAM.

## Prerequisites

This script is designed to run on any standard Linux distribution. It utilizes the following common command-line utilities which are typically pre-installed:
- `top`
- `free`
- `df`
- `ps`
- `awk`
- `grep`
- `sed`

## Installation and Usage

1. **Clone the repository** (or download the script directly):
   ```bash
   git clone https://github.com/yourusername/server-performance-stats.git
   cd "server-performance-stats"
   ```

2. **Make the script executable:**
   ```bash
   chmod +x server-stats.sh
   ```

3. **Run the script:**
   ```bash
   ./server-stats.sh
   ```

## Example Output

```text
===============================================
           Server Performance Stats            
===============================================

---------- CPU Usage ----------
Total CPU Usage: 12.4%

---------- Memory Usage ----------
Total: 15617 MB
Used:  6599 MB (42.26%)
Free:  5100 MB (32.66%)

---------- Disk Usage ----------
Total: 196G
Used:  147G (79%)
Free:  40G

---------- Top 5 Processes by CPU Usage ----------
    PID USER     CMD                         %CPU %MEM
      1 root     /sbin/init                   0.0  0.0
     13 root     /lib/systemd/systemd-journ   0.0  0.1
     14 root     /sbin/multipathd -d -s       0.0  0.0

---------- Top 5 Processes by Memory Usage ----------
    PID USER     CMD                         %MEM %CPU
   3145 user     /usr/lib/firefox/firefox     4.5  1.2
   1502 user     /usr/bin/gnome-shell         3.2  0.5
    981 root     /usr/lib/snapd/snapd         1.1  0.0

===============================================
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.
