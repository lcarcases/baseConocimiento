-- Percona Query Analytics or the Percona Monitoring and Management (PMM) 

To retrieve detailed information about individual queries and their performance, you would typically need to enable the MySQL slow query log or use additional tools like the Percona Query Analytics or the Percona Monitoring and Management (PMM) tool.

The slow query log can be enabled in MySQL by setting the `slow_query_log` variable to `ON`. This log records queries that exceed a certain threshold execution time specified by the `long_query_time` variable. The slow query log can be parsed and analyzed to extract individual queries and their performance characteristics.

Percona Query Analytics and PMM are specialized tools that provide more comprehensive query analysis and performance monitoring capabilities. They capture and analyze query metrics, execution plans, and other performance-related information to help optimize the performance of your MySQL database.