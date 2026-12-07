
-- ============================================================
-- Project  : Oracle RMAN Backup Monitoring Toolkit
-- Script   : 04_rman_archivelog_backup_check.sql
-- Purpose  : Monitor RMAN archive log backup jobs
-- Database : Oracle Database 19c
-- Author   : Sabari Alagirisamy
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100
SET VERIFY OFF
SET FEEDBACK ON

COLUMN SESSION_KEY FORMAT 999999999
COLUMN STATUS FORMAT A28
COLUMN START_TIME FORMAT A20
COLUMN END_TIME FORMAT A20
COLUMN DURATION_MINUTES FORMAT 999999.99
COLUMN OUTPUT_GB FORMAT 999999.99
COLUMN DEVICE_TYPE FORMAT A15

PROMPT
PROMPT =========================================================
PROMPT       RMAN ARCHIVELOG BACKUP MONITORING
PROMPT                  LAST 30 DAYS
PROMPT =========================================================

SELECT
    SESSION_KEY,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI:SS') AS START_TIME,
    TO_CHAR(END_TIME, 'DD-MON-YYYY HH24:MI:SS') AS END_TIME,
    ROUND(ELAPSED_SECONDS / 60, 2) AS DURATION_MINUTES,
    ROUND(OUTPUT_BYTES / POWER(1024, 3), 2) AS OUTPUT_GB,
    OUTPUT_DEVICE_TYPE AS DEVICE_TYPE
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    INPUT_TYPE = 'ARCHIVELOG'
    AND START_TIME >= SYSDATE - 30
ORDER BY
    START_TIME DESC;

PROMPT
PROMPT =========================================================
PROMPT       ARCHIVELOG BACKUP STATUS SUMMARY
PROMPT =========================================================

SELECT
    STATUS,
    COUNT(*) AS TOTAL_JOBS,
    ROUND(SUM(OUTPUT_BYTES) / POWER(1024, 3), 2) AS TOTAL_OUTPUT_GB,
    ROUND(AVG(ELAPSED_SECONDS) / 60, 2) AS AVG_DURATION_MINUTES
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    INPUT_TYPE = 'ARCHIVELOG'
    AND START_TIME >= SYSDATE - 30
GROUP BY
    STATUS
ORDER BY
    TOTAL_JOBS DESC;

PROMPT
PROMPT =========================================================
PROMPT       ARCHIVELOG MONITORING COMPLETED
PROMPT =========================================================
