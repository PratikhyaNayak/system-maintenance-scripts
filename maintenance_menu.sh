#!/bin/bash
LOGFILE="/home/$USER/system_maintenance.log"

# Maintenance Menu Script
while true; do
    echo "===== System Maintenance Suite =====" | tee -a "$LOGFILE"
    echo "1. Run Backup" | tee -a "$LOGFILE"
    echo "2. Update & Cleanup" | tee -a "$LOGFILE"
    echo "3. Monitor Logs" | tee -a "$LOGFILE"
    echo "4. Exit" | tee -a "$LOGFILE"
    read -p "Choose an option [1-4]: " choice

    case $choice in
        1) ./backup.sh | tee -a "$LOGFILE" ;;
        2) ./update_cleanup.sh | tee -a "$LOGFILE" ;;
        3) ./log_monitor.sh | tee -a "$LOGFILE" ;;
        4) echo "Exiting..." | tee -a "$LOGFILE"; exit 0 ;;
        *) echo "Invalid choice! Please try again." | tee -a "$LOGFILE" ;;
    esac
    echo "" | tee -a "$LOGFILE"
done

