SET MARKUP CSV ON DELIMITER ',' QUOTE OFF
SET FEEDBACK OFF
SET PAGESIZE 0
SET LINESIZE 1000
SPOOL &1
SELECT sid, serial#, username, status, machine, program, sql_id, last_call_et
FROM v$session
WHERE type = 'USER';
SPOOL OFF
EXIT;

