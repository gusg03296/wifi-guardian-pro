#!/data/data/com.termux/files/usr/bin/bash

LOGFILE="wifi_log.txt"

echo "🔥 WiFi Guardian PRO iniciado..." >> $LOGFILE

while true
do
    RESPONSE=$(ping -c 3 8.8.8.8)
    LOSS=$(echo "$RESPONSE" | grep -oP '\d+(?=% packet loss)')

    if [ "$LOSS" -ge 50 ]; then
        echo "⚠️ Alta pérdida de paquetes: $LOSS%" | tee -a $LOGFILE
        termux-vibrate -d 500
        svc wifi disable
        sleep 5
        svc wifi enable
        echo "🔄 WiFi reiniciado" | tee -a $LOGFILE
    else
        echo "✅ Conexión estable ($LOSS% pérdida)" >> $LOGFILE
    fi

    sleep 20
done
