
-- ============================================================
-- Project  : Oracle RMAN Backup Monitoring Toolkit
-- Script   : 01_rman_backup_summary.sql
-- Purpose  : Monitor RMAN backup job execution and status
-- Database : Oracle Database 19c
-- Author   : Sabari Alagirisamy
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100
SET VERIFY OFF
SET FEEDBACK ON

COLUMN SESSION_KEY FORMAT 999999999
COLUMN INPUT_TYPE FORMAT A18
COLUMN STATUS FORMAT A25
COLUMN START_TIME FORMAT A20
COLUMN END_TIME FORMAT A20
COLUMN ELAPSED_MINUTES FORMAT 999999.99
COLUMN INPUT_GB FORMAT 999999.99
COLUMN OUTPUT_GB FORMAT 999999.99
COLUMN DEVICE_TYPE FORMAT A15

PROMPT
PROMPT =========================================================
PROMPT           RMAN BACKUP SUMMARY - LAST 30 DAYS
PROMPT =========================================================

SELECT
    SESSION_KEY,
    INPUT_TYPE,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI:SS') AS START_TIME,
    TO_CHAR(END_TIME, 'DD-MON-YYYY HH24:MI:SS') AS END_TIME,
    ROUND(ELAPSED_SECONDS / 60, 2) AS ELAPSED_MINUTES,
    ROUND(INPUT_BYTES / POWER(1024, 3), 2) AS INPUT_GB,
    ROUND(OUTPUT_BYTES / POWER(1024, 3), 2) AS OUTPUT_GB,
    OUTPUT_DEVICE_TYPE AS DEVICE_TYPE
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
ORDER BY
    START_TIME DESC;

PROMPT
PROMPT =========================================================
PROMPT              RMAN BACKUP SUMMARY COMPLETED
PROMPT =========================================================
