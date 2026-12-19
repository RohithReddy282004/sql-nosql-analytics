# SQL & NoSQL Analytics: AdventureWorks and Yelp

**UNT BCIS 5420, Foundations of Database Management Systems (Spring 2025)**

Hands-on querying and database design on Microsoft's **AdventureWorks** sales database (SQL Server) and the **Yelp** business dataset (MongoDB).

## Contents
| File | Topics |
| --- | --- |
| [`sql/01_select_filter_sort.sql`](sql/01_select_filter_sort.sql) | SELECT, TOP, WHERE, LIKE, ORDER BY |
| [`sql/02_aggregations_group_by.sql`](sql/02_aggregations_group_by.sql) | COUNT/SUM/AVG/MIN/MAX, DISTINCT, GROUP BY, HAVING |
| [`sql/03_subqueries_in_exists.sql`](sql/03_subqueries_in_exists.sql) | Subqueries with IN across Person and Sales schemas |
| [`sql/04_inner_joins.sql`](sql/04_inner_joins.sql) | Multi-table INNER JOINs (orders, special offers, territories) |
| [`mongodb/yelp_business_queries.js`](mongodb/yelp_business_queries.js) | MongoDB find() with $gte, $gt, $lt, $eq, $and |
| [`docs/`](docs/) | Conceptual ER design, logical relational design, normalization to 3NF |

## Skills demonstrated
SQL (T-SQL) · Joins & subqueries · Aggregation · MongoDB · ER modeling · Normalization (1NF→3NF) · Relational schema design

## 🖥️ Slides (PPTX)
In-class database design exercises, completed:
- [Conceptual database design (e-commerce scenario)](slides/01_conceptual_database_design.pptx)
- [Functional dependency](slides/02_functional_dependency.pptx)
- [Transforming ER diagrams to relations](slides/03_er_to_relations.pptx)
- [Mapping supertype / subtype relations](slides/04_mapping_supertype_subtype.pptx)
