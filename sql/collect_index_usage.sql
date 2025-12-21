SET MARKUP CSV ON DELIMITER ',' QUOTE OFF
SET FEEDBACK OFF
SET PAGESIZE 0
SET LINESIZE 1000
SPOOL &1
SELECT i.owner, i.index_name, i.table_name, i.leaf_blocks, u.used
FROM dba_indexes i
LEFT JOIN v$object_usage u
ON i.index_name = u.index_name AND i.owner = u.index_owner
WHERE i.owner NOT IN ('SYS','SYSTEM')
ORDER BY i.owner, i.index_name;
SPOOL OFF
EXIT;

