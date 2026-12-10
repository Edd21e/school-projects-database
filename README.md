# School Projects Database

School database projects and SQL exercises using MySQL and MariaDB.

## Projects

| Project | Database | Description |
| --- | --- | --- |
| [Benotungsdatenbank](Benotungsdatenbank/) | MySQL / MariaDB | A school grading database with students, classes, teachers, subjects, assessments, individual grades, and report card grades. |

## Benotungsdatenbank

- [IST diagram](Benotungsdatenbank/Benotungsdatenbank_IST.drawio) documents the original model and its confirmed foreign keys.
- [SOLL diagram](Benotungsdatenbank/Benotungsdatenbank_SOLL.drawio) shows the proposed model with additional relationships and a report card grade table.
- [Schema](Benotungsdatenbank/schema.sql) reconstructs the nine tables from the SOLL diagram. It also includes the two teacher columns used by the classroom queries.
- [SQL exercises](Benotungsdatenbank/ITA_Verwaltung_Abfragen.sql) cover filtering, sorting, grouping, and joins.

Run the schema in a fresh MySQL or MariaDB instance, then run the exercise queries. The schema starts with empty tables. Use fictional records to try the queries with data.
