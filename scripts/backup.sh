#!/bin/bash
# Homelab Backup Script

BACKUP_DIR="$HOME/backups/$(date +%Y%m%d)"
mkdir -p "$BACKUP_DIR"

echo "Starting backup at $(date)"

# Backup Vaultwarden (MOST IMPORTANT!)
echo "Backing up Vaultwarden..."
sudo cp -r vaultwarden-data "$BACKUP_DIR/"

# Backup Pi-hole
echo "Backing up Pi-hole..."
sudo cp -r pihole "$BACKUP_DIR/"

# Backup Uptime Kuma
echo "Backing up Uptime Kuma..."
sudo cp -r uptime-kuma "$BACKUP_DIR/"

# Backup Homepage
echo "Backing up Homepage..."
sudo cp -r homepage "$BACKUP_DIR/"

# Compress everything
cd "$HOME/backups"
tar -czf "homelab-backup-$(date +%Y%m%d).tar.gz" "$(date +%Y%m%d)"
rm -rf "$(date +%Y%m%d)"

# Keep only last 7 backups
ls -t homelab-backup-*.tar.gz | tail -n +8 | xargs -r rm

echo "Backup completed: homelab-backup-$(date +%Y%m%d).tar.gz"
echo "Backup location: $HOME/backups/"
