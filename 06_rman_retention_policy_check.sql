-- ============================================================
-- Script  : 06_rman_retention_policy_check.sql
-- Purpose : Review RMAN backup retention configuration
-- Database: Oracle Database
-- Type    : Read-only diagnostic
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100
SET VERIFY OFF

COLUMN NAME FORMAT A35
COLUMN VALUE FORMAT A100

PROMPT
PROMPT ==============================================
PROMPT RMAN CONFIGURATION REVIEW
PROMPT ==============================================

SELECT
    NAME,
    VALUE
FROM
    V$RMAN_CONFIGURATION
ORDER BY
    NAME;

PROMPT
PROMPT ==============================================
PROMPT RETENTION POLICY DETAILS
PROMPT ==============================================

SELECT
    NAME,
    VALUE
FROM
    V$RMAN_CONFIGURATION
WHERE
    UPPER(NAME) LIKE '%RETENTION%';

PROMPT
PROMPT ==============================================
PROMPT END OF REPORT
PROMPT ==============================================
