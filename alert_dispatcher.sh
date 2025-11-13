#!/bin/bash

# Alert dispatcher script - fetches alerts from Prometheus API and logs them

PROMETHEUS_URL="http://localhost:9090"
LOG_FILE="alerts.log"

# Function to log with timestamp
log_alert() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Function to fetch and process alerts
fetch_alerts() {
    local response
    response=$(curl -s "${PROMETHEUS_URL}/api/v1/alerts")
    
    if [ $? -ne 0 ]; then
        log_alert "ERROR: Failed to fetch alerts from Prometheus"
        return 1
    fi
    
    # Parse JSON response and extract active alerts
    local alerts
    alerts=$(echo "$response" | grep -o '"state":"firing"' | wc -l)
    
    if [ "$alerts" -gt 0 ]; then
        log_alert "ALERT: $alerts active alert(s) detected"
        
        # Extract alert details (simplified parsing)
        echo "$response" | grep -o '"alertname":"[^"]*"' | while read -r alert; do
            alertname=$(echo "$alert" | cut -d'"' -f4)
            log_alert "  - Alert: $alertname"
        done
    else
        log_alert "INFO: No active alerts"
    fi
}

# Main execution
echo "Starting alert dispatcher..."
log_alert "Alert dispatcher started"

# Run continuously with 30-second intervals
while true; do
    fetch_alerts
    sleep 30
done