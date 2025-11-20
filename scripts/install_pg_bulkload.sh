#!/bin/bash
set -e

# 1. Detect PostgreSQL version
PG_VERSION=$(psql --version | awk '{print $3}' | cut -d. -f1)
echo "Detected PostgreSQL version: $PG_VERSION"

# 2. Install prerequisites
sudo apt update
sudo apt install -y git build-essential postgresql postgresql-contrib "postgresql-server-dev-$PG_VERSION"

# 3. Clone pg_bulkload (if not already)
if [ ! -d "$HOME/pg_bulkload" ]; then
  git clone https://github.com/ossc-db/pg_bulkload.git $HOME/pg_bulkload
fi

# 4. Build and install
cd $HOME/pg_bulkload
make clean || true
make USE_PGXS=1
sudo make USE_PGXS=1 install

# 5. Locate extension dir
EXTDIR=$(pg_config --sharedir)/extension
echo "PostgreSQL extension directory is: $EXTDIR"

# 6. Copy control + SQL files if not already present
if [ ! -f "$EXTDIR/pg_bulkload.control" ]; then
  echo "Copying pg_bulkload extension files..."
  sudo cp $HOME/pg_bulkload/data/pg_bulkload* "$EXTDIR/"
fi

# 7. Restart Postgres
echo "Restarting PostgreSQL..."
sudo service postgresql restart

echo "✅ pg_bulkload installed. Now run inside psql:"
echo "   CREATE EXTENSION pg_bulkload;"
