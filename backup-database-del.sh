#!/bin/sh
echo "Deleting PostgreSQL DB dump"
FileName=$(date +"%Y-%m-%d")
#FileName=$(date +"%Y-%m-%d-T-%H-%M-%S")
DumpDir="/home/ubuntu/immich/library/database-backup/"

# Ensure the dump directory exists
mkdir -p "$DumpDir"

rm -f "$DumpDir/${FileName}_dump.sql"
