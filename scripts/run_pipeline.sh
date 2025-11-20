#!/bin/bash
# run_pipeline.sh
# End-to-end Reddit data processing pipeline using PostgreSQL
# Personal project version

set -e

DB_NAME="postgres"
DB_USER="postgres"

# Resolve repository root relative to this script
ROOT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"

echo "🚀 Creating database tables..."
psql -U $DB_USER -d $DB_NAME -f "$ROOT_DIR/sql/create_tables.sql"

echo "🔗 Setting up relationships..."
psql -U $DB_USER -d $DB_NAME -f "$ROOT_DIR/sql/create_relations.sql"

echo "📦 Loading data (CSV COPY)..."
# By default, use simple COPY commands that expect CSVs in $ROOT_DIR/data
# If you prefer pg_bulkload, add your .ctl files and replace this section.
psql -U $DB_USER -d $DB_NAME -f "$ROOT_DIR/sql/bulk_load.sql" || true

echo "🧮 Running analytical queries..."
psql -U $DB_USER -d $DB_NAME -f "$ROOT_DIR/sql/queries.sql"

echo "✅ Pipeline execution complete!"
