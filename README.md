# Observability & Monitoring Stack

A lightweight observability setup using Prometheus, Node Exporter, and Grafana to monitor a local web service.

## Quick Start

1. **Start the stack:**
   ```bash
   docker-compose up -d
   ```

2. **Access services:**
   - Demo App: http://localhost:3000
   - Prometheus: http://localhost:9090
   - Grafana: http://localhost:3001 (admin/admin)

3. **Import Grafana dashboard:**
   - Go to Grafana → Dashboards → Import
   - Upload `grafana-dashboard.json`

4. **Run alert dispatcher:**
   ```bash
   chmod +x alert_dispatcher.sh
   ./alert_dispatcher.sh
   ```

## Services

- **Demo App**: Express.js app with `/metrics` endpoint
- **Prometheus**: Metrics collection and alerting
- **Node Exporter**: System metrics
- **Grafana**: Visualization dashboard

## Monitoring Features

- CPU usage monitoring (alerts when > 70%)
- Memory usage tracking
- App response time metrics
- Request rate monitoring
- App availability alerts

## Testing Alerts

Generate load to trigger alerts:
```bash
# Generate requests
for i in {1..100}; do curl http://localhost:3000; done

# Stop app to trigger availability alert
docker-compose stop app
```