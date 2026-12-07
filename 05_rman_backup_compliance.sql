
-- ============================================================
-- Project  : Oracle RMAN Backup Monitoring Toolkit
-- Script   : 05_rman_backup_compliance.sql
-- Purpose  : Review RMAN backup completion and freshness
-- Database : Oracle Database 19c
-- Author   : Sabari Alagirisamy
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100
SET VERIFY OFF
SET FEEDBACK ON

DEFINE backup_age_days = 7

COLUMN INPUT_TYPE FORMAT A20
COLUMN STATUS FORMAT A28
COLUMN LAST_BACKUP FORMAT A22
COLUMN AGE_DAYS FORMAT 999999.99
COLUMN COMPLIANCE_STATUS FORMAT A25

PROMPT
PROMPT =========================================================
PROMPT          RMAN BACKUP COMPLIANCE REVIEW
PROMPT =========================================================

SELECT
    INPUT_TYPE,
    STATUS,
    TO_CHAR(START_TIME, 'DD-MON-YYYY HH24:MI:SS') AS LAST_BACKUP,
    ROUND(SYSDATE - START_TIME, 2) AS AGE_DAYS,
    CASE
        WHEN STATUS = 'COMPLETED'
         AND START_TIME >= SYSDATE - &backup_age_days
        THEN 'WITHIN THRESHOLD'
        ELSE 'REVIEW REQUIRED'
    END AS COMPLIANCE_STATUS
FROM
    V$RMAN_BACKUP_JOB_DETAILS
WHERE
    INPUT_TYPE IN ('DB FULL', 'DB INCR')
    AND START_TIME = (
        SELECT MAX(B.START_TIME)
        FROM V$RMAN_BACKUP_JOB_DETAILS B
        WHERE B.INPUT_TYPE = V$RMAN_BACKUP_JOB_DETAILS.INPUT_TYPE
    )
ORDER BY
    INPUT_TYPE;

PROMPT
PROMPT =========================================================
PROMPT        RMAN BACKUP COMPLIANCE REVIEW COMPLETED
PROMPT =========================================================

UNDEFINE backup_age_days
