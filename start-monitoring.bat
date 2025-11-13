@echo off
echo Starting Observability Stack...
echo.
echo Make sure Docker Desktop is running before executing this script.
echo.
pause

echo Building and starting services...
docker-compose up -d

echo.
echo Services starting up...
echo - Demo App: http://localhost:3000
echo - Prometheus: http://localhost:9090  
echo - Grafana: http://localhost:3001 (admin/admin)
echo.
echo Waiting for services to be ready...
timeout /t 30

echo.
echo Testing demo app...
curl http://localhost:3000

echo.
echo Setup complete! Import grafana-dashboard.json in Grafana to see metrics.
pause