-- Calculate response coverage
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.forms (id TEXT PRIMARY KEY, district TEXT, reply TEXT);

INSERT INTO unishop.forms VALUES ('A', 'West', 'Yes'), ('B', 'West', NULL), ('C', 'South', 'No'), ('D', 'South', 'Yes');

SELECT COUNT(*) AS invited
FROM unishop.forms;

SELECT COUNT(reply) AS answered
FROM unishop.forms;
