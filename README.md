
# Reddit Data Processing Pipeline

A personal project demonstrating how to:
- Design a PostgreSQL schema for Reddit-style data
- Load large CSVs efficiently (supports `COPY`; optional `pg_bulkload`)
- Run analytical SQL queries for insights

## Repository Layout
```
reddit-data-pipeline/
├── sql/
│   ├── create_tables.sql          # DDL for authors, subreddits, submissions, comments
│   ├── create_relations.sql       # PKs, FKs, constraints, indexes (if any)
│   ├── queries.sql                # Example analytics queries
│   └── bulk_load.sql              # COPY commands (expects CSVs in ./data)
├── scripts/
│   ├── install_pg_bulkload.sh     # (optional) setup helper
│   └── run_pipeline.sh            # end-to-end runner
├── docs/
│   └── project_description.pdf    # background/context doc
├── data/                          # put CSVs here (not included by default)
└── README.md
```

## Prerequisites
- PostgreSQL 14+ installed and running
- A user with access to the `postgres` database (defaults in scripts: user `postgres`, db `postgres`)

Optional:
- `pg_bulkload` if you want maximum ingest speed

## Usage
```bash
# Clone and enter the repo
git clone <your-fork-or-repo-url>
cd reddit-data-pipeline

# (Optional) install pg_bulkload
bash scripts/install_pg_bulkload.sh

# Run the pipeline
bash scripts/run_pipeline.sh
```

### Loading Data
By default, `sql/bulk_load.sql` uses `COPY` and expects the following files in `./data`:
- `authors.csv`
- `subreddits.csv`
- `submissions.csv`
- `comments.csv`

If you use `pg_bulkload`, add your `.ctl` control files and replace the COPY step in `scripts/run_pipeline.sh` with `pg_bulkload your_control.ctl` lines.

## Notes
- The schema matches column names in the provided CSVs (e.g., `over18`).
- Some boolean-like columns are stored as TEXT to accommodate `'True'/'False'` values.
