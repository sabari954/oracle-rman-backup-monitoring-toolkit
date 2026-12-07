-- ============================================================
-- Script  : 07_rman_backup_health_report.sql
-- Purpose : Consolidated RMAN backup health report
-- Database: Oracle Database
-- Type    : Read-only diagnostic
-- Period  : Last 30 days
-- ============================================================

SET LINESIZE 220
SET PAGESIZE 100
SET VERIFY OFF

COLUMN INPUT_TYPE FORMAT A15
COLUMN STATUS FORMAT A30
COLUMN START_TIME FORMAT A20
COLUMN END_TIME FORMAT A20
COLUMN ELAPSED_MINUTES FORMAT 999999.99
COLUMN INPUT_GB FORMAT 999999.99
COLUMN OUTPUT_GB FORMAT 999999.99

PROMPT
PROMPT ==========================================================
PROMPT RMAN BACKUP HEALTH REPORT - LAST 30 DAYS
PROMPT ==========================================================

SELECT
    INPUT_TYPE,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI') AS START_TIME,
    TO_CHAR(END_TIME, 'DD-MON-YYYY HH24:MI') AS END_TIME,
    ROUND(ELAPSED_SECONDS / 60, 2) AS ELAPSED_MINUTES,
    ROUND(INPUT_BYTES / POWER(1024, 3), 2) AS INPUT_GB,
    ROUND(OUTPUT_BYTES / POWER(1024, 3), 2) AS OUTPUT_GB
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
ORDER BY
    START_TIME DESC;

PROMPT
PROMPT ==========================================================
PROMPT BACKUP STATUS SUMMARY
PROMPT ==========================================================

SELECT
    STATUS,
    COUNT(*) AS TOTAL_JOBS,
    ROUND(AVG(ELAPSED_SECONDS) / 60, 2) AS AVG_DURATION_MINUTES,
    ROUND(SUM(OUTPUT_BYTES) / POWER(1024, 3), 2) AS TOTAL_OUTPUT_GB
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    START_TIME >= SYSDATE - 30
GROUP BY
    STATUS
ORDER BY
    TOTAL_JOBS DESC;

PROMPT
PROMPT ==========================================================
PROMPT FAILED OR WARNING BACKUP JOBS
PROMPT ==========================================================

SELECT
    SESSION_KEY,
    INPUT_TYPE,
    STATUS,
    START_TIME,
    END_TIME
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
PROMPT ==========================================================
PROMPT END OF REPORT
PROMPT ==========================================================
