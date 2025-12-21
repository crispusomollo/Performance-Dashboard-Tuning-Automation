SET MARKUP CSV ON DELIMITER ',' QUOTE OFF
SET FEEDBACK OFF
SET PAGESIZE 0
SET LINESIZE 2000
SPOOL &1
SELECT sql_id, parsing_schema_name, executions,
       elapsed_time/1000000 elapsed_sec,
       cpu_time/1000000 cpu_sec, buffer_gets, disk_reads
FROM v$sql
WHERE parsing_schema_name NOT IN ('SYS','SYSTEM')
ORDER BY elapsed_time DESC FETCH FIRST 50 ROWS ONLY;
SPOOL OFF
EXIT;

