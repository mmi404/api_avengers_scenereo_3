#!/bin/bash

# Load testing script to generate traffic and potentially trigger alerts

echo "Starting load test..."

# Generate continuous requests to the demo app
for i in {1..50}; do
    curl -s http://localhost:3000 > /dev/null &
    curl -s http://localhost:3000/health > /dev/null &
    sleep 0.1
done

echo "Load test completed. Check Grafana dashboard for metrics."