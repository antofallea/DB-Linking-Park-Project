# Blinkin' Park — Relational Database Engineering Project

<p align="left">
  <a href="https://github.com/antofallea/DB-Linking-Park-Project/actions/workflows/ci.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/antofallea/DB-Linking-Park-Project/ci.yml?style=for-the-badge&label=PostgreSQL_CI&logo=githubactions" alt="PostgreSQL CI" />
  </a>
  <img src="https://img.shields.io/badge/PostgreSQL-16_DDL_%2F_DML-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/Tables-12_Normalized-10b981?style=for-the-badge" alt="12 Tables" />
  <a href="https://github.com/antofallea/DB-Linking-Park-Project/releases">
    <img src="https://img.shields.io/github/v/release/antofallea/DB-Linking-Park-Project?style=for-the-badge&color=0ea5e9" alt="Release" />
  </a>
  <img src="https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge" alt="MIT License" />
</p>

End-to-end conceptual, logical, and physical **PostgreSQL** database design for **Blinkin' Park**, an urban smart-parking operator in Turin managing open-air parking zones and enclosed garages (~365,000 annual vehicle stays).

## Architecture Overview

```mermaid
erDiagram
    ZONA ||--o{ PARCHEGGIO : groups
    DIPENDENTE ||--o{ PARCHEGGIO : manages
    DIPENDENTE ||--o{ TURNO : works
    DIPENDENTE ||--o{ SANZIONE : issues
    PARCHEGGIO ||--o{ TURNO : patrolled_by
    PARCHEGGIO ||--o{ SOSTA : hosts
    PARCHEGGIO ||--o{ VALUTAZIONE : receives
    UTENTE ||--o{ VEICOLO : owns
    UTENTE ||--o{ ABBONAMENTO : subscribes
    UTENTE ||--o{ VALUTAZIONE : submits
    VEICOLO ||--o{ SOSTA : parks
    SOSTA ||--o{ SANZIONE : triggers
    ZONA ||--o{ SCONTO : applies_to
    UTENTE ||--o{ SCONTO_UTENTE : receives
    SCONTO ||--o{ SCONTO_UTENTE : granted_via
```

## Key Engineering Decisions

- **12 Normalized Tables**: `ZONA`, `DIPENDENTE`, `PARCHEGGIO`, `UTENTE`, `VEICOLO`, `ABBONAMENTO`, `SOSTA`, `TURNO`, `SANZIONE`, `VALUTAZIONE`, `SCONTO`, `SCONTO_UTENTE`.
- **Controlled Redundancy & I/O Optimization**: Real-time spot availability counters (`disp_moto`, `disp_auto`, `disp_camion`) stored directly on `PARCHEGGIO` reduce live availability lookups from `O(N)` full scans over `SOSTA` to `O(1)` atomic reads, backed by quantitative volume/access-table analysis.
- **Strict Database-Level Integrity**: Composite primary keys, foreign keys, non-negative availability `CHECK` guards, exclusive garage-manager vs. open-zone constraints, and generic vs. zone-scoped discount constraints.

## Repository Contents

- [`PROGETTO BD 26 FALLEA ANTONIO.pdf`](PROGETTO%20BD%2026%20FALLEA%20ANTONIO.pdf) — Full technical report (Requirements, Glossary, E-R Diagram, Business Rules, Volume & Access Tables, Restructuring, DDL/DML).
- [`sql/01_schema.sql`](sql/01_schema.sql) — Complete PostgreSQL DDL creation script for all 12 tables and constraints.
- [`sql/02_seed.sql`](sql/02_seed.sql) — Realistic DML sample seeding script.
- [`sql/03_queries_and_checks.sql`](sql/03_queries_and_checks.sql) — Constraint verification tests & analytical reporting queries.

## Quick Run (PostgreSQL)

```bash
createdb blinkin_park
psql -d blinkin_park -f sql/01_schema.sql
psql -d blinkin_park -f sql/02_seed.sql
psql -d blinkin_park -f sql/03_queries_and_checks.sql
```
