# Complete Setup Guide

## Prerequisites
- Docker Desktop installed and running
- Git (for repository management)

## Step-by-Step Setup

### 1. Start Docker Desktop
Ensure Docker Desktop is running on your system.

### 2. Start the Monitoring Stack
```bash
# Windows
start-monitoring.bat

# Linux/Mac
docker-compose up -d
```

### 3. Verify Services
- **Demo App**: http://localhost:3000
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3001 (login: admin/admin)

### 4. Import Grafana Dashboard
1. Open Grafana at http://localhost:3001
2. Login with admin/admin
3. Go to Dashboards → Import
4. Upload `grafana-dashboard.json`
5. Configure data source as Prometheus: http://prometheus:9090

### 5. Test Alert System
```bash
# Generate load to test metrics
chmod +x test-load.sh
./test-load.sh

# Start alert dispatcher
chmod +x alert_dispatcher.sh
./alert_dispatcher.sh
```

### 6. Trigger Alerts
```bash
# Stop app to trigger availability alert
docker-compose stop app

# Check alerts in Prometheus
# Visit: http://localhost:9090/alerts
```

## Monitoring Endpoints
- `/metrics` - App metrics (Prometheus format)
- `/health` - App health check
- Prometheus targets: http://localhost:9090/targets
- Grafana dashboards: http://localhost:3001/dashboards

## Troubleshooting
- Check container logs: `docker-compose logs [service-name]`
- Restart services: `docker-compose restart`
- Clean restart: `docker-compose down && docker-compose up -d`