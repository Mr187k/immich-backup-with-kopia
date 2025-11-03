#!/bin/sh
echo "Creating a PostgreSQL DB dump"
FileName=$(date +"%Y-%m-%d")
#FileName=$(date +"%Y-%m-%d-T-%H-%M-%S")
DumpDir="/home/ubuntu/immich/library/database-backup/"

# Ensure the dump directory exists
mkdir -p "$DumpDir"

# Run the pg_dumpall command without compression (why? refer to this https://immich.app/docs/guides/template-backup-script ) inside the Docker container and compress the output
if docker exec -t immich_postgres pg_dumpall --clean --if-exists --username=postgres > "$DumpDir/${FileName}_dump.sql"; then
  echo "Database dump created successfully: $DumpDir/${FileName}_dump.sql"
else
  echo "Failed to create database dump" >&2
  exit 1
fi

#old command to back up 
#docker exec -t immich_postgres pg_dumpall --clean --if-exists --username=postgres > /home/ubuntu/immich/library/database-backup/immich-database.sql
