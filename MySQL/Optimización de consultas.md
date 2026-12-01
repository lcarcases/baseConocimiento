
-- Hacer que MySQL no haga caché de tus consultas. Muy útil para cuando estás evaluando el performance:

```
SELECT SQL_NO_CACHE COUNT (1) 
FROM ...
WHERE ...
```

Hacemos uso del  *SQL_NO_CACHE*


-- Obtener el QUERY TIME DISTRIBUTION

  
To obtain query time distribution on MySQL, you can leverage the MySQL Performance Schema, which provides a wealth of information about query execution, including query execution times. Here's how you can retrieve query time distribution:

1.  **Enable Performance Schema**: Ensure that the Performance Schema is enabled in your MySQL server configuration. You can do this by setting the `performance_schema` parameter to `ON` in the MySQL configuration file or by running the following query in the MySQL command-line client:

```
SET GLOBAL performance_schema = ON;
```

2.  **Configure Query Time Collection**: Configure the Performance Schema to collect query execution time data by enabling the `events_statements_history` consumer. This can be done by executing the following query:


```
UPDATE performance_schema.setup_consumers 
SET enabled = 'YES' 
WHERE name = 'events_statements_history';
```


3.  **Query Time Distribution Query**: Use the following query to retrieve the query time distribution:

```
SELECT TRUNCATE(timer_wait / 1000000000000, 6) AS query_time, 
       COUNT(*) AS query_count 
FROM performance_schema.events_statements_history 
GROUP BY TRUNCATE(timer_wait / 1000000000000, 6) 
ORDER BY query_time;
```

This query retrieves the query time (`timer_wait` column) in seconds and the corresponding count of queries (`query_count`) within each time interval. The results are grouped by query time and ordered in ascending order.
    
You can modify the `TRUNCATE` function parameter to adjust the precision of the query time distribution. For example, using `TRUNCATE(..., 3)` would round the query time to three decimal places.
    

The above query retrieves query time distribution from the Performance Schema's `events_statements_history` table. It provides a breakdown of queries based on their execution time intervals. By analyzing this distribution, you can identify queries that take longer to execute and optimize them accordingly.

Note that the Performance Schema consumes some overhead, so it's advisable to enable it selectively during performance analysis and disable it when not needed to minimize its impact on the database server's performance.

![[query_time_distribution.png]]

En la imagen anterior cada *#* representa una ejecución de la consulta, en este ejemplo podmeos ver que la mayoría de las veces la consulta se ejecutó en 10 milisegundos

-- Performance Schema Profiling

```
SELECT event_id, sql_text
FROM performance_schema.events_statements_history_long
WHERE sql_text like '%select * from city%'
```

La consulta anterior es para obtener información acerca de una consulta que ha sido ejecutada en varias ocasiones (tiempo ejecución, etc). Pero para ello primero tenemos que obtener cierta infromación del profile schema

![[profile_schema.png]]

El *event_id* lo usamos para identificar la consulta en específico

Luego ejecutamos la siguiente consulta:

```
SELECT event_name AS Stage,
             round(timer_wait/pow(10,12),6) AS Duration
FROM events_stages_history_long
WHERE nesting_event_id = 54;
```

![[executions_time.png]]
Lo normal es que la mayor parte del tiempo la tenga la fase de *Sending data* tal como vemos en la imagen anterior. El campo *Duration* está en segundos, entonces en el ejemplo anterior 0.000676 es lo mismo que 676 microsegundos.


-- Consultas que usan los DBA para identificar consultas problemáticas:

DBA experts commonly utilize various queries from the `performance_schema` schema to identify and optimize problematic queries. Here are some of the most frequently used queries:

1.  **Identifying High-Load Queries**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.events_statements_summary_by_digest ORDER BY sum_timer_wait DESC LIMIT 10;`
    
    This query retrieves the top 10 queries with the highest cumulative wait time (`sum_timer_wait`) from the `events_statements_summary_by_digest` table. It helps identify queries that contribute the most to the overall load on the database server.
    
2.  **Identifying Slow Queries**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.events_statements_history WHERE timer_wait > <threshold>;`
    
    By specifying a suitable threshold value, this query retrieves slow queries from the `events_statements_history` table based on their execution time (`timer_wait`). It helps identify queries that exceed a specific threshold and might require optimization.
    
3.  **Analyzing Query Execution Plans**:
    
    sqlCopy code
    
    `EXPLAIN <query>;`
    
    The `EXPLAIN` statement provides insights into the execution plan of a specific query. It helps DBAs understand how the query is being processed, including the tables being accessed, the join types, the indexes used, and the estimated row counts. By analyzing the execution plan, DBAs can identify potential inefficiencies and optimize query performance by adding or modifying indexes, rewriting queries, or adjusting join strategies.
    
4.  **Monitoring Query Latency**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.events_statements_current WHERE user = '<username>';`
    
    This query retrieves the currently executing queries (`events_statements_current`) for a specific user. By monitoring the `TIMER_WAIT` column, DBAs can identify queries with high latency and investigate potential performance issues.
    
5.  **Identifying Resource-Intensive Queries**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.events_statements_summary_by_user_by_event_name WHERE user = '<username>' ORDER BY total_latency DESC LIMIT 10;`
    
    This query retrieves the top 10 resource-intensive queries (`events_statements_summary_by_user_by_event_name`) for a specific user, sorted by total latency (`total_latency`). It helps identify queries that consume significant resources and might require optimization.
    

These are just a few examples of the queries DBA experts commonly use from the `performance_schema` schema. The specific queries used may vary depending on the DBA's preferences, the nature of the performance issue, and the database workload. Additionally, custom queries can be built using various tables and views provided by the Performance Schema to gather more specific performance information and address unique optimization scenarios.

6.  **Identifying Locking and Blocking Queries**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.metadata_locks;`
    
    This query retrieves information about currently active metadata locks. By analyzing the metadata locks, DBAs can identify queries that are causing lock contention and blocking other queries, leading to performance issues.
    
7.  **Analyzing Index Usage**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.table_io_waits_summary_by_index_usage;`
    
    This query provides information on index usage and I/O waits. It helps DBAs understand which indexes are heavily used or underutilized. By identifying inefficient index usage, DBAs can optimize query performance by adding, modifying, or removing indexes.
    
8.  **Tracking InnoDB Buffer Pool Usage**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.innodb_buffer_stats_by_table;`
    
    This query retrieves information about InnoDB buffer pool usage by table. It helps DBAs identify tables that consume a significant portion of the buffer pool and may benefit from optimizing queries or adjusting the buffer pool size.
    
9.  **Analyzing Temporary Tables Usage**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.events_statements_summary_by_digest WHERE digest_text LIKE '%CREATE TEMPORARY TABLE%';`
    
    This query identifies queries that create temporary tables. Creating temporary tables can impact performance due to disk I/O. By monitoring and optimizing queries involving temporary tables, DBAs can reduce the performance impact and improve overall query performance.
    
10.  **Identifying I/O-Intensive Queries**:
    
    
    `SELECT * FROM performance_schema.events_statements_summary_by_digest WHERE SUM(timer_wait) / SUM(rows_sent) > <threshold>;`
    
By specifying a suitable threshold, this query identifies queries with high I/O activity. By optimizing queries that have a high ratio of timer wait to rows sent, DBAs can reduce disk I/O and improve overall query performance.
    

These additional queries provide deeper insights into specific aspects of query performance, such as locking, index usage, buffer pool utilization, temporary table usage, and I/O activity. By leveraging these queries and analyzing the corresponding metrics, DBA experts can identify bottlenecks, optimize problematic queries, and improve the overall performance and efficiency of the database system.

11  **Analyzing Query Execution Statistics**:
    
    
    `SELECT * FROM performance_schema.events_statements_summary_by_digest WHERE schema_name = '<database_name>' ORDER BY avg_timer_wait DESC LIMIT 10;`
    
This query retrieves the top 10 queries with the highest average timer wait time (`avg_timer_wait`) for a specific database. It helps identify queries that have a significant impact on performance and may require optimization.
    
12.  **Identifying I/O Bottlenecks**:
    
    sqlCopy code
    
    `SELECT * FROM performance_schema.file_summary_by_instance WHERE total_latency > <threshold>;`
    
By specifying a suitable threshold value, this query retrieves information about files that contribute to I/O latency. It helps DBAs identify potential I/O bottlenecks and optimize queries that heavily access these files.
    
13.  **Monitoring Query Execution Plan Changes**:
    
    `SELECT * FROM performance_schema.events_statements_history_with_exec_stats ORDER BY last_seen DESC LIMIT 10;`
    
This query retrieves the last 10 executed statements, including their execution statistics, from the `events_statements_history_with_exec_stats` table. It helps track changes in query execution plans over time, allowing DBAs to identify variations and take appropriate optimization actions.
    
14.  **Analyzing Table and Index Sizes**:

    
    `SELECT * FROM performance_schema.table_statistics WHERE TABLE_SCHEMA = '<database_name>' ORDER BY DATA_LENGTH DESC LIMIT 10;`
    
This query retrieves the top 10 largest tables (`table_statistics`) in a specific database, sorted by data length (`DATA_LENGTH`). It helps identify tables that contribute to storage consumption and may require optimization or partitioning.
    
15.  **Monitoring Connection Usage**:

    
    `SELECT * FROM performance_schema.threads WHERE PROCESSLIST_STATE = '<state>';`
    
By specifying a specific state (e.g., 'Executing' or 'Locked'), this query retrieves information about threads in that state from the `threads` table. It helps DBAs monitor connection usage and identify queries or processes that are causing contention or delays.
    

These additional queries provide insights into various aspects of query performance, including execution statistics, I/O bottlenecks, execution plan changes, table and index sizes, and connection usage. By using these queries and analyzing the corresponding metrics, DBA experts can gain a comprehensive understanding of the database's performance characteristics, identify optimization opportunities, and address specific performance issues effectively.


-- Técnicas de optimización que usan los DBA

  
When a DBA identifies a query with optimization issues, they can apply various query optimization techniques to fine-tune the query and improve its performance. Here is a step-by-step description of some common optimization techniques used by DBAs:

1.  **Analyze Query Execution Plan**: The DBA begins by analyzing the query's execution plan to understand how the database engine is executing the query. This involves using the `EXPLAIN` statement to retrieve information about the query's join type, access methods, index usage, and estimated row counts. The DBA examines the execution plan to identify potential inefficiencies and areas for improvement.
    
2.  **Review Indexes**: The DBA reviews the existing indexes on the tables involved in the query. They consider the columns used in the `WHERE` clause, `JOIN` conditions, and `ORDER BY` clause to determine if the appropriate indexes are in place. If necessary, the DBA creates new indexes or modifies existing ones to better support the query's filtering and sorting requirements.
    
3.  **Rewrite the Query**: If the DBA identifies complex or inefficient portions of the query, they may rewrite it to simplify the logic or introduce more optimal constructs. This could involve rewriting subqueries as joins, eliminating unnecessary calculations or functions, or restructuring the query to reduce the number of operations.
    
4.  **Optimize Joins**: If the query involves multiple tables and joins, the DBA examines the join conditions and determines if they are optimal. They may consider changing the join type (e.g., using `INNER JOIN` instead of `LEFT JOIN` if appropriate) or reordering the tables in the join to leverage indexes and reduce the number of rows processed.

      Reordering the tables in a join query can reduce the number of rows processed and improve query performance by taking advantage of indexes more effectively. The logic behind this optimization technique lies in the way indexes are structured and accessed.

     When joining tables, the order in which the tables are listed in the query can influence the optimizer's choice of join strategy and the indexes that can be used efficiently. By reordering the tables, the DBA aims to position the table with the most selective and efficient index as the first table in the join sequence.

    The first table in the join sequence is typically referred to as the "driving" table. If an index can be utilized on the driving table, it allows the database engine to perform an index-based lookup to identify a subset of rows that satisfy the join conditions. This reduced subset of rows is then used to match with the corresponding rows from the subsequent tables, resulting in fewer rows being processed overall.

   Recommendations for reordering tables in joins to leverage indexes effectively:

  4.1.  **Analyze Index Selectivity**: Determine the selectivity of the indexes on each table involved in the join. Selectivity refers to the percentage of rows in a table that match a particular value. Identify the table with the most selective index, which filters out a large number of rows.
    
  4.2.  **Position the Selective Table First**: Place the table with the most selective index as the first table in the join sequence. This allows the database engine to use the index on this table to identify a smaller subset of rows early in the join process.
    
  4.3.  **Consider Join Conditions**: Ensure that the join conditions are properly defined and optimized. The join conditions should ideally leverage the indexes available on the driving table and subsequent tables.
    
  4.4.  **Evaluate Query Performance**: Benchmark and test the query with different table orderings to evaluate the performance impact. Use database query profiling and performance monitoring tools to measure the execution time and resource utilization for each ordering.
    
 4.5.  **Be Mindful of Query Semantics**: While reordering tables can improve performance, it is crucial to consider the query's semantics and ensure the result set remains accurate. Reordering tables should not change the query's intended behavior or introduce incorrect results.
    

 It's important to note that the effectiveness of reordering tables in joins depends on factors such as the size of the tables, the selectivity of indexes, the nature of the join conditions, and the data distribution. Therefore, it's recommended to analyze and test different join orderings to determine the optimal arrangement for each specific query and database environment.
    
5.  **Query Caching**: The DBA evaluates whether query caching is appropriate for the query. They consider the query's frequency of execution, the volatility of the underlying data, and the impact of caching on overall system performance. If caching is beneficial, they configure the database to cache the query results to improve subsequent execution times.
    
6.  **Partitioning**: If the query involves large tables, the DBA assesses whether partitioning can improve query performance. They analyze the query's filtering conditions and consider partitioning the table based on those conditions. This technique allows the database to scan only the relevant partitions, reducing the overall data accessed and improving query execution time.
    
7.  **Optimize Configuration and Resources**: The DBA reviews the database server's configuration and resource allocation to ensure optimal performance for the query. This includes assessing parameters such as buffer sizes, query cache size, thread concurrency, and memory allocation. The DBA may adjust these settings to allocate appropriate resources and optimize the query's execution.
    
8.  **Benchmark and Test**: After applying the optimization techniques, the DBA benchmarks and tests the query to measure the performance improvements. They execute the query with representative data and workload scenarios to validate the optimizations and ensure that they have achieved the desired improvements. If necessary, the DBA iterates through the optimization process again to further fine-tune the query.
    

Throughout the optimization process, the DBA leverages their expertise, knowledge of the database system, and understanding of the specific query's requirements to make informed decisions. They monitor the impact of optimizations on overall system performance, prioritize queries based on their importance and impact, and continuously iterate on the optimization process to maintain optimal query performance.

9.   Rewrite complex queries to simplify and optimize them.
10.   Use appropriate join types (`INNER JOIN`, `LEFT JOIN`, etc.) and join conditions.
11. Avoid excessive or unnecessary subqueries.
12.   Optimize WHERE clauses by using appropriate comparison operators and indexes.
13.   Utilize appropriate LIMIT clauses to limit result sets.
 14.  Consider partitioning large tables to improve query performance.

15.  **Avoid SELECT * and Retrieve Only Needed Columns**: Instead of using `SELECT *`, specify the required columns explicitly. Retrieving only the necessary columns reduces network traffic and memory usage. It can also prevent unnecessary disk I/O if the table has wide rows with many unused or large columns.
    
16.  **Minimize Data Transfer Size**: When returning query results, use techniques to minimize the data transfer size. This includes compressing data during transmission (e.g., using GZIP compression), using pagination techniques (e.g., LIMIT/OFFSET or keyset pagination) to retrieve data in smaller chunks, and leveraging server-side pagination.
    
17.  **Use Prepared Statements or Parameterized Queries**: Utilize prepared statements or parameterized queries to promote query plan reuse and avoid SQL injection vulnerabilities. Prepared statements allow the database to optimize query execution and reduce the overhead of parsing and planning queries repeatedly.
    
18.  **Avoid Using Functions on Columns in WHERE Clauses**: Applying functions to columns in WHERE clauses can prevent the use of indexes. Whenever possible, restructure the query to avoid applying functions directly to indexed columns. Instead, transform the constant or parameter being compared to match the indexed column's format or data type.
    
19.  **Review and Optimize Subqueries**: Analyze subqueries within the query to ensure they are necessary and efficient. Consider if subqueries can be rewritten as joins or if they can be simplified by using temporary tables or common table expressions (CTEs). Optimizing subqueries can often result in significant performance improvements.
    
20.  **Use Indexes Wisely**: Regularly review and optimize indexes based on query patterns and data access patterns. Remove unused or redundant indexes to reduce overhead during data modifications. Consider multi-column indexes for queries that involve multiple columns in WHERE clauses or JOIN conditions.
    
21.  **Monitor and Tune Database Configuration**: Continuously monitor and adjust database configuration parameters to align with the workload and system resources. This includes buffer sizes, query cache configuration, thread concurrency, memory allocation, and other relevant settings. Tuning the database configuration can have a significant impact on overall query performance.
    
22.  **Utilize Database Query Optimizer Hints**: When necessary, consider using database-specific query optimizer hints to guide the query execution plan. Optimizer hints can provide directives to the query optimizer on how to approach query execution, such as index hints, join order hints, or caching hints. However, use hints judiciously and only when necessary, as the database's built-in query optimizer typically performs well in most cases.

23.  **Avoid Using ORDER BY RAND()**: Using `ORDER BY RAND()` to retrieve random rows from a large table can be highly inefficient. Instead, consider alternative methods such as selecting a random ID or using sampling techniques to achieve the desired randomness without incurring excessive performance costs.
    
24.  **Cache Frequently Used Data**: Identify queries that retrieve data that doesn't change frequently and consider caching the results. Caching can be implemented using in-memory data stores, such as Redis or Memcached, or through application-level caching mechanisms. This can significantly reduce the load on the database and improve query response times.
    
25.  **Optimize Data Types**: Review the data types used for columns in your tables and ensure they are appropriately sized. Using excessively large data types can lead to increased disk I/O, memory usage, and decreased query performance. Choose the smallest data type that can accommodate the data being stored.
    
26.  **Consider Denormalization**: Denormalization involves combining and duplicating data from multiple tables into a single table. This technique can be beneficial for read-intensive workloads, as it reduces the number of table joins required and improves query performance. However, denormalization should be used judiciously to maintain data integrity and ensure that the benefits outweigh the potential drawbacks.
    
27.  **Optimize Disk I/O**: Analyze the disk I/O patterns of your queries and optimize disk access. This can include techniques such as using solid-state drives (SSDs) for improved read and write performance, distributing data across multiple disks or disk arrays to parallelize I/O operations, and configuring proper file system caching options.
    
28.  **Utilize Query Rewrite and Views**: Query rewrite involves transforming a query into an equivalent but more efficient form. This can be achieved through techniques such as rewriting subqueries as joins, simplifying complex expressions, or eliminating redundant calculations. Additionally, views can be used to predefine complex or frequently executed queries, simplifying their usage and optimizing performance.
    
29.  **Optimize Network Traffic**: Reduce network latency and overhead by minimizing the amount of data transferred between the database server and client applications. This can be achieved by using efficient protocols (e.g., binary protocols like MySQL's native protocol), compressing data during transmission, and implementing client-side caching mechanisms.
    
30.  **Regularly Monitor and Tune**: Continuously monitor the performance of your queries and database system using monitoring tools and query profiling. Identify performance bottlenecks, investigate slow queries, and make necessary adjustments to indexes, query structure, or configuration settings. Regular tuning ensures that your optimizations remain effective over time.

31.  **Outer Join to Inner Join Rewrite**: Rewriting an outer join as an inner join can improve performance by eliminating the need to return NULL values for unmatched rows. By specifying additional conditions in the WHERE clause, the outer join is transformed into an inner join, resulting in a more efficient query execution plan.
    
32.  **Correlated Subquery Unnesting**: Correlated subquery unnesting transforms correlated subqueries into equivalent join operations. By identifying dependencies between the subquery and outer query, the optimizer can rewrite the query to eliminate the need for nested subqueries, leading to improved performance.
    
33.  **Inline View to Join Rewrite**: When an inline view (subquery in the FROM clause) is used, rewriting it as a join operation can sometimes yield better performance. By converting the inline view into a derived table and joining it with other tables, the query optimizer can optimize the join order and apply appropriate join algorithms.
    
34.  **Scalar Subquery Caching**: Scalar subquery caching involves caching the result of a scalar subquery and reusing it across multiple rows or queries. This optimization technique reduces the overhead of executing the subquery multiple times and can significantly improve query performance.
    
35.  **Predicate Splitting**: Predicate splitting divides a complex WHERE condition into multiple simpler conditions. By splitting the predicate into smaller parts, the query optimizer can apply more effective indexing strategies and potentially eliminate unnecessary joins or scans.
    
36.  **Top-N Optimization**: Top-N optimization focuses on optimizing queries that retrieve a specified number of rows, such as the top 10 results. By using appropriate indexing, sorting, and limiting techniques, the optimizer can efficiently retrieve only the required number of rows, improving query performance.
    
37.  **Materialized Subquery**: A materialized subquery involves executing a subquery once and storing the results in a temporary table. The temporary table can then be referenced multiple times in the main query, reducing the need to execute the subquery repeatedly.
    
38.  **Query Decomposition**: Query decomposition breaks down a complex query into simpler, separate queries. By dividing the query into multiple steps or stages, each optimized independently, the overall query performance can be improved.
    
39.  **Query Merging**: Query merging combines multiple queries with similar structures or conditions into a single optimized query. By merging queries, redundant calculations and scans can be eliminated, leading to improved efficiency.

40. **Connection Pooling**: Use connection pooling to reuse database connections instead of creating a new connection for each query. Connection pooling reduces the overhead of establishing new connections, resulting in improved query response times.

41.  **Indexing Strategies**: Evaluate and optimize your indexing strategies by analyzing query patterns and identifying frequently accessed columns or conditions. Creating appropriate indexes can significantly speed up query execution by reducing the number of disk I/O operations required. This includes considering covering indexes, multi-column indexes, and adjusting index column order based on query usage.

     41.1.  **Primary Key Index**: A primary key index is created on the primary key column(s) of a table. It ensures uniqueness and provides fast access for operations that use the primary key.
    
     41.2.  **Unique Index**: A unique index enforces the uniqueness of values in one or more columns. It allows efficient lookup and prevents duplicate entries.
    
     41.3.  **Clustered Index**: A clustered index determines the physical order of data in a table. It affects the organization of the entire table, and typically, there can be only one clustered index per table. It provides fast access to the data, particularly when retrieving ranges of values.
    
     41.4.  **Non-clustered Index**: A non-clustered index is a separate structure from the table that contains a copy of the indexed column(s) and a reference to the corresponding rows. It allows fast retrieval of specific values but may require additional lookups to retrieve other columns.
    
     41.5.  **Composite Index**: A composite index is created on multiple columns. It can be useful when queries involve conditions on multiple columns or require sorting on a specific combination of columns.
    
     41.6.  **Covering Index**: A covering index includes all the columns required by a query, eliminating the need for a separate table lookup. It can improve performance by allowing the query to be satisfied entirely from the index.
    
     41.7.  **Full-Text Index**: A full-text index is used to optimize text-based searches, allowing efficient searching for words or phrases within large text columns.
    
     41.8.  **Spatial Index**: A spatial index is designed for storing and querying spatial data, such as points, lines, and polygons. It enables efficient spatial operations like distance calculations and bounding box queries.
    
     41.9.  **Hash Index**: A hash index uses a hashing function to map keys to index values. It provides fast equality searches but is less effective for range queries or sorting.
    
     41.10.  **Bitmap Index**: A bitmap index uses bitmap vectors to represent the presence or absence of values for a specific column or set of columns. It is efficient for low-cardinality columns, where values are repeated frequently.
    
     41.11.  **Partial Index**: A partial index is created on a subset of rows that satisfy a specific condition. It reduces the index size and improves query performance for queries that match the partial index condition.
    
     41.12.  **Function-Based Index**: A function-based index is created on a derived value from one or more columns. It allows indexing on calculated values or transformations of columns, enabling efficient queries on those expressions.

43. **Query Rewriting for Aggregation**: When working with aggregate functions such as SUM, AVG, or COUNT, consider rewriting the query to use window functions or pre-calculated summary tables. These techniques can improve the performance of aggregate queries by reducing the amount of data processed or leveraging pre-aggregated results.

44. **Query Tuning with Histograms**: Utilize histograms, which provide statistical information about the distribution of data in columns, to aid in query optimization. Histograms help the query optimizer make informed decisions about join strategies, index selection, and predicate filtering.

45. **Index-only Scans**: Ensure that your queries are able to perform index-only scans whenever possible. This means that the required data can be retrieved solely from the index without the need to access the actual table data. Index-only scans can significantly reduce disk I/O and improve query performance.

46. **Query Rewriting with EXISTS or NOT EXISTS**: Rewrite certain subqueries using EXISTS or NOT EXISTS instead of IN or NOT IN. EXISTS and NOT EXISTS can be more efficient because they stop processing as soon as a match is found, whereas IN and NOT IN may need to scan the entire set of values.

47. **Query Rewriting with UNION ALL**: Consider rewriting queries that use UNION to use UNION ALL whenever possible. UNION ALL combines the result sets of multiple queries without removing duplicates, which can improve performance compared to the default UNION operator, which performs duplicate elimination.

48. **Query Rewrite with CASE Statements**: Rewrite complex conditional logic in queries using CASE statements instead of multiple OR or AND conditions. CASE statements can be easier for the optimizer to optimize, leading to more efficient query execution.

49. **Query Optimization through Query Rewrite Rules**: Some database systems provide the ability to define query rewrite rules. These rules allow you to transform queries into equivalent, more efficient forms. By creating and utilizing query rewrite rules, you can optimize queries and improve overall performance.

50. **Query Optimization through Query Rewrite for Scalar Functions**: Evaluate queries that utilize scalar functions and consider rewriting them to eliminate or minimize the use of functions in critical parts of the query. Scalar functions can sometimes hinder query performance, so optimizing their usage can lead to better execution times.

      Consider the following original query that utilizes a scalar function in the WHERE clause:

      `SELECT * FROM employees WHERE YEAR(hire_date) = 2022;`

      The `YEAR()` function is applied to the `hire_date` column to extract the year, and then the equality comparison is performed. However, using functions in the WHERE clause can hinder query performance, especially when the function is applied to a column. In this case, the function would prevent the use of an index on the `hire_date` column.

      To optimize the query and eliminate the function from the critical part, you can rewrite it as follows:

      `SELECT * FROM employees WHERE hire_date >= '2022-01-01' AND hire_date < '2023-01-01';`

      In this revised query, the function `YEAR()` is replaced with a range comparison on the `hire_date` column directly. By specifying a range using date literals, you allow the database optimizer to utilize any available index on the `hire_date` column efficiently.

      This query rewrite eliminates the need for the scalar function and allows the database optimizer to make better use of indexes, potentially improving the query's performance.

       Keep in mind that this is just one example of how you can rewrite a query to minimize the use of functions. The specific approach may vary depending on the database system and the context of the query. It's important to carefully analyze the query, understand the impact of the function, and consider alternative approaches that avoid or minimize the use of functions in critical parts of the query.


-- Detectar índices que son poco usados:

```
SELECT
    TABLE_NAME,
    INDEX_NAME,
    SEQ_IN_INDEX,
    TABLE_ROWS,
    DATA_LENGTH,
    INDEX_LENGTH
FROM
    information_schema.STATISTICS
WHERE
    TABLE_SCHEMA = 'your_database_name'
    AND INDEX_NAME NOT LIKE 'PRIMARY' -- Exclude primary key index
    AND INDEX_NAME NOT LIKE '%%_pkey' -- Exclude primary key index for partitioned tables
    AND INDEX_NAME NOT LIKE '%%_idx' -- Exclude index for partitioned tables
    AND INDEX_NAME NOT LIKE '%%_key' -- Exclude unique key index for partitioned tables
    AND NON_UNIQUE = 1 -- Non-unique indexes only
    AND SEQ_IN_INDEX = 1 -- Consider only the first column of the index
    AND TABLE_ROWS > 0 -- Exclude empty tables
    AND (ROWS_READ = 0 OR ROWS_READ IS NULL)
    AND (ROWS_FETCHED = 0 OR ROWS_FETCHED IS NULL)
ORDER BY
    DATA_LENGTH + INDEX_LENGTH DESC;

```

El output sería algo como lo siguiente:

```
+--------------+-------------+--------------+------------+-------------+--------------+
| TABLE_NAME   | INDEX_NAME  | SEQ_IN_INDEX | TABLE_ROWS | DATA_LENGTH | INDEX LE
+--------------+-------------+--------------+------------+-------------+--------------+
| customers    | idx_email   | 1            | 1000       | 8192        | 0            |
| orders       | idx_status  | 1            | 5000       | 32768       | 0            |
| products     | idx_price   | 1            | 2000       | 16384       | 0            |
+--------------+-------------+--------------+------------+-------------+--------------+

```

![[unused_index.png]]

In this example, the query result shows three unused indexes:

1.  Table `customers` has an index named `idx_email` with the first column in the index. It has 1000 rows, a data length of 8192 bytes, and no index length since it is not being used.
    
2.  Table `orders` has an index named `idx_status` with the first column in the index. It has 5000 rows, a data length of 32768 bytes, and no index length since it is not being used.
    
3.  Table `products` has an index named `idx_price` with the first column in the index. It has 2000 rows, a data length of 16384 bytes, and no index length since it is not being used.
    

These results indicate that the indexes `idx_email`, `idx_status`, and `idx_price` are not being utilized in any queries, as there are zero rows read or fetched using those indexes.