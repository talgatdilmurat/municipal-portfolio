# Project 2 — Service Request SQL Database

**Stack:** MySQL 8 / PostgreSQL / SQL Server · SQL · CSV

A normalized relational database for managing municipal service requests with full reporting capabilities.

## Schema — 6 Tables

| Table | Purpose |
|-------|---------|
| `departments` | City departments handling different issue types |
| `assets` | Physical infrastructure assets (roads, lights, parks) |
| `crews` | Field crews assigned to resolve work orders |
| `citizens` | Residents/requesters submitting issues |
| `service_requests` | Core work order table (linked to all others) |
| `status_history` | Audit trail of every status change |

## Files

| File | Description |
|------|-------------|
| `01_schema.sql` | CREATE TABLE statements with indexes and FK constraints |
| `02_seed_data.sql` | 20 service requests + supporting data for London, ON |
| `03_reporting_queries.sql` | 12 analytical SQL queries |
| `service_requests_dataset.csv` | Flat CSV export for GIS / Excel analysis |

## Quick Start

```sql
-- MySQL
CREATE DATABASE municipal_service_requests;
USE municipal_service_requests;

SOURCE 01_schema.sql;
SOURCE 02_seed_data.sql;
SOURCE 03_reporting_queries.sql;
```

## Reporting Queries Summary

| # | Query | Use Case |
|---|-------|----------|
| 1 | Open requests by department | Workload distribution |
| 2 | High-priority open requests | Daily triage |
| 3 | Average resolution time by issue type | KPI tracking |
| 4 | Volume by issue type | Resource planning |
| 5 | Requests by ward | Geographic analysis |
| 6 | Overdue requests | Escalation report |
| 7 | Crew workload summary | Capacity planning |
| 8 | Monthly volume trend | Management reporting |
| 9 | Intake channel analysis | Digital adoption |
| 10 | Full request detail (joined) | Staff case view |
| 11 | Status history audit trail | Compliance/audit |
| 12 | Asset condition vs. complaints | Infrastructure priority |
