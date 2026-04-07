
#!/usr/bin/env bash

# ----------------------------
# MongoDB Backup Script
# ----------------------------

# 1. Configuration
MONGO_HOST="localhost"
MONGO_PORT="27017"
MONGO_USER=""
MONGO_PASS=""
DB_NAME="your_database"
BACKUP_DIR="/path/to/backup"
DATE=$(date +%F_%H-%M-%S)

# 2. Create backup folder if not exists
sudo mkdir -p "$BACKUP_DIR"

# 3. Run mongodump
if [[ -n "$MONGO_USER" && -n "$MONGO_PASS" ]]; then
    mongodump --host $MONGO_HOST --port $MONGO_PORT --username $MONGO_USER --password $MONGO_PASS --db $DB_NAME --out "$BACKUP_DIR/backup_$DATE"
else
    mongodump --host $MONGO_HOST --port $MONGO_PORT --db $DB_NAME --out "$BACKUP_DIR/backup_$DATE"
fi

# 4. Check if backup succeeded
if [ $? -eq 0 ]; then
    echo "Backup successful! Stored in $BACKUP_DIR/backup_$DATE"
else
    echo "Backup failed!"
    exit 1
fi
