# Learn4Immigrants

IT125 Team 3: Ermiyas Hailemichael, Juliet Coston, Brian Reinhard, Takeo Shimazu

## Problem
Education and job-training information for immigrants is spread across many websites.
This database puts programs and providers in one searchable place.

## ER Diagram
```mermaid
erDiagram
    providers ||--o{ educational_resources : offers
    providers {
        int id PK
        varchar name
        text contact_info
        varchar location
    }
    educational_resources {
        int id PK
        varchar title
        text description
        varchar url
        varchar category
        int provider_id FK
        int min_age
        varchar eligible_categories
    }
```

## Files
- `schema.sql`: tables and keys
- `data.sql`: 7 providers and 13 programs
- `queries.sql`: four demo queries
- `views.sql`: the program_directory view

## How to run (PostgreSQL)
```
createdb learn4immigrants_demo
psql -d learn4immigrants_demo -f schema.sql
psql -d learn4immigrants_demo -f data.sql
psql -d learn4immigrants_demo -f queries.sql
psql -d learn4immigrants_demo -f views.sql
```

## How to run (MySQL Workbench)
1. Open and run `mysql_setup.sql` once to create the database and load the data.
2. Open `mysql_demo.sql` to run the four queries and the view.

## Slide Show
<a href="https://docs.google.com/presentation/d/1TmGqdBzETHVhe-BaAdwiiNWEAz_1GpfWj7tU8Q1awVw/edit?usp=sharing" target="_blank">Slide Shows</a>
