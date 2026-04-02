# Automated Log Cleanup & Disk Monitoring

This project automates log file cleanup and monitors disk usage using Bash scripting and cron scheduling.

## Features

* Deletes log files older than 7 days
* Monitors disk usage
* Displays warning when disk usage exceeds threshold
* Automated execution using cron

## Tech Stack

* Linux
* Bash
* Cron

## Project Structure

log-cleanup-monitor/
├── logs/
└── cleanup.sh

## Run Script

chmod +x cleanup.sh
./cleanup.sh

## Cron Setup

0 2 * * * /home/ec2-user/log-cleanup-monitor/cleanup.sh

## Use Case

Helps automate server maintenance by cleaning old logs and preventing disk space issues.

