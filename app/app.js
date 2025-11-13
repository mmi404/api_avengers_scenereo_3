const express = require('express');
const client = require('prom-client');

const app = express();
const port = 3000;

// Create metrics
const httpRequestDuration = new client.Histogram({
  name: 'app_response_time_seconds',
  help: 'Duration of HTTP requests in seconds',
  buckets: [0.1, 0.5, 1, 2, 5]
});

const httpRequestsTotal = new client.Counter({
  name: 'app_requests_total',
  help: 'Total number of HTTP requests'
});

// Middleware to track metrics
app.use((req, res, next) => {
  const start = Date.now();
  httpRequestsTotal.inc();
  
  res.on('finish', () => {
    const duration = (Date.now() - start) / 1000;
    httpRequestDuration.observe(duration);
  });
  
  next();
});

// Routes
app.get('/', (req, res) => {
  // Simulate variable response time
  const delay = Math.random() * 1000;
  setTimeout(() => {
    res.json({ message: 'Hello World!', timestamp: new Date().toISOString() });
  }, delay);
});

app.get('/health', (req, res) => {
  res.json({ status: 'healthy', uptime: process.uptime() });
});

app.get('/metrics', async (req, res) => {
  res.set('Content-Type', client.register.contentType);
  res.end(await client.register.metrics());
});

app.listen(port, () => {
  console.log(`Demo app listening at http://localhost:${port}`);
});