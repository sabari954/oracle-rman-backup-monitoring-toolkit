# Oracle RMAN Backup Monitoring Toolkit

## Overview
A collection of read-only SQL scripts designed to help Oracle
Database Administrators monitor and review RMAN backup
operations.

The toolkit provides visibility into backup execution status,
failures, duration, archive log backups, backup freshness,
retention configuration, and overall backup health.

## Features

1. RMAN Backup Summary
2. RMAN Backup Failure Monitoring
3. RMAN Backup Duration Analysis
4. Archive Log Backup Monitoring
5. Backup Freshness and Compliance Review
6. RMAN Retention Policy Configuration Review
7. Consolidated RMAN Backup Health Report

## Requirements
- Oracle Database with RMAN backup history available.
- SQL Developer or SQL*Plus.
- Read access to the required dynamic performance views.
- Appropriate privileges to query V$RMAN_BACKUP_JOB_DETAILS
  and V$RMAN_CONFIGURATION.

## Usage
1. Clone or download this repository.
2. Connect to the Oracle database using an authorized account.
3. Open the required SQL script in SQL Developer.
4. Execute the script and review the output.
5. Investigate any failed or warning backup jobs.

## Safety
- Scripts are designed for read-only monitoring.
- No backup, restore, or deletion operations are executed.
- Review scripts in a non-production environment before
  using them in production.

## Limitations
- Results depend on available RMAN repository history.
- Empty results do not necessarily indicate a backup failure.
- Backup freshness checks are indicative and should be
  evaluated against the organization's backup policy.
- Configuration review does not validate recoverability.
- These scripts do not replace RMAN restore validation.

## Author
Sabari Alagirisamy

## Contribution
Oracle DBA Monitoring and Diagnostic Toolkit
