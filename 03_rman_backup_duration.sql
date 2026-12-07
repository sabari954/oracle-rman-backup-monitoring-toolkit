
-- ============================================================
-- Project  : Oracle RMAN Backup Monitoring Toolkit
-- Script   : 03_rman_backup_duration.sql
-- Purpose  : Analyze RMAN backup execution duration
-- Database : Oracle Database 19c
-- Author   : Sabari Alagirisamy
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100
SET VERIFY OFF
SET FEEDBACK ON

COLUMN SESSION_KEY FORMAT 999999999
COLUMN INPUT_TYPE FORMAT A18
COLUMN STATUS FORMAT A25
COLUMN START_TIME FORMAT A20
COLUMN END_TIME FORMAT A20
COLUMN DURATION_MINUTES FORMAT 999999.99

PROMPT
PROMPT =========================================================
PROMPT          RMAN BACKUP DURATION ANALYSIS
PROMPT                   LAST 30 DAYS
PROMPT =========================================================

SELECT
    SESSION_KEY,
    INPUT_TYPE,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI:SS') AS START_TIME,
    TO_CHAR(END_TIME, 'DD-MON-YYYY HH24:MI:SS') AS END_TIME,
    ROUND(ELAPSED_SECONDS / 60, 2) AS DURATION_MINUTES
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
ORDER BY
    ELAPSED_SECONDS DESC;

PROMPT
PROMPT =========================================================
PROMPT       BACKUP DURATION SUMMARY BY BACKUP TYPE
PROMPT =========================================================

SELECT
    INPUT_TYPE,
    COUNT(*) AS TOTAL_JOBS,
    ROUND(AVG(ELAPSED_SECONDS) / 60, 2) AS AVG_MINUTES,
    ROUND(MAX(ELAPSED_SECONDS) / 60, 2) AS MAX_MINUTES,
    ROUND(MIN(ELAPSED_SECONDS) / 60, 2) AS MIN_MINUTES
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
GROUP BY
    INPUT_TYPE
ORDER BY
    MAX(ELAPSED_SECONDS) DESC;

PROMPT
PROMPT =========================================================
PROMPT        RMAN BACKUP DURATION ANALYSIS COMPLETED
PROMPT =========================================================
