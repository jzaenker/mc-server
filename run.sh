#!/usr/bin/env sh

backup_loop() {
    while true; do
        sleep 3600
        echo "Backup to github started!!!"
        git add .
        git commit -m "routine backup"
        git push
        echo "Backup complete!"
    done
}

backup_loop &
BACKUP_PID=$!
trap 'kill "$BACKUP_PID" 2>/dev/null' EXIT

while true; do
    java -Xmx1024M -Xms1024M -jar server.jar nogui
    [ $? -eq 0 ] && break
    echo "Java exited with code $? — restarting..."
    sleep 1
done
