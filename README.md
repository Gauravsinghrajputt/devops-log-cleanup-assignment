# DevOps Log Cleanup Automation

## Problem
Application servers accumulate log files in `/var/log`, which eventually consumes disk space.  
To maintain storage efficiency while preserving logs for compliance, we implemented an automated log archiving solution.

## Solution
A Bash script that:
- Identifies `.log` files older than **30 days**
- Uploads them to an **AWS S3 bucket**
- Deletes local files only after successful upload
- Sends an **email summary report**
- Runs automatically every midnight using **cron**

## Technologies Used
- Linux (Ubuntu)
- Bash Scripting
- AWS S3
- AWS CLI
- Cron
- Mailutils

## Script Workflow
1. Scan `/var/log` directory.
2. Identify `.log` files older than 30 days.
3. Upload logs to S3 bucket.
4. Verify upload success.
5. Delete local logs.
6. Generate execution report.
7. Send email notification.

## Cron Automation
0 0 * * * /opt/log-cleanup/cleanup.sh >> /var/log/log-cleanup.log 2>&1


Runs the script every day at midnight.

## Deployment Strategy for 50+ EC2 Instances

To run this script across multiple EC2 instances without manual login, we can use:

**AWS Systems Manager (SSM) Run Command**

Benefits:
- Execute commands across multiple EC2 instances
- No SSH required
- Centralized management
- IAM based secure access

## Demo Steps

Create old log:

sudo touch /var/log/demo.log
sudo touch -d "40 days ago" /var/log/demo.log


Run script:
sudo ./cleanup.sh



Verify S3 upload:
aws s3 ls s3://pocketpills-log-archive




