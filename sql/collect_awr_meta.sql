SET MARKUP CSV ON DELIMITER ',' QUOTE OFF
SET FEEDBACK OFF
SET PAGESIZE 0
SET LINESIZE 1000
SPOOL &1
SELECT snap_id, begin_interval_time, end_interval_time
FROM dba_hist_snapshot
WHERE begin_interval_time >= SYSDATE - 1
ORDER BY snap_id;
SPOOL OFF
EXIT;

