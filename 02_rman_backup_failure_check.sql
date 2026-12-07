
-- ============================================================
-- Project  : Oracle RMAN Backup Monitoring Toolkit
-- Script   : 02_rman_backup_failure_check.sql
-- Purpose  : Identify failed RMAN backup jobs
-- Database : Oracle Database 19c
-- Author   : Sabari Alagirisamy
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100
SET VERIFY OFF
SET FEEDBACK ON

COLUMN SESSION_KEY FORMAT 999999999
COLUMN INPUT_TYPE FORMAT A18
COLUMN STATUS FORMAT A30
COLUMN START_TIME FORMAT A20
COLUMN END_TIME FORMAT A20
COLUMN ELAPSED_MINUTES FORMAT 999999.99

PROMPT
PROMPT =========================================================
PROMPT       RMAN BACKUP FAILURE MONITORING - LAST 30 DAYS
PROMPT =========================================================

SELECT
    SESSION_KEY,
    INPUT_TYPE,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI:SS') AS START_TIME,
    TO_CHAR(END_TIME, 'DD-MON-YYYY HH24:MI:SS') AS END_TIME,
    ROUND(ELAPSED_SECONDS / 60, 2) AS ELAPSED_MINUTES
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
    AND STATUS IN (
        'FAILED',
        'COMPLETED WITH ERRORS',
        'COMPLETED WITH WARNINGS'
    )
ORDER BY
    START_TIME DESC;

PROMPT
PROMPT =========================================================
PROMPT          RMAN FAILURE CHECK COMPLETED
PROMPT =========================================================
