# Quick Start - Single Command

## Start Everything
```bash
./start.sh
```

This will:
- ✓ Start PostgreSQL database
- ✓ Create database if needed
- ✓ Start all 4 backend services
- ✓ Start Angular frontend

Wait 1-2 minutes, then open: **http://localhost:4200**

## Stop Everything
```bash
./stop-all.sh
```

## Monitor Logs
```bash
tail -f logs/product-service.log
```

## Troubleshooting

**If services don't start:**
```bash
# Check logs
cat logs/product-service.log

# Restart
./stop-all.sh
./start.sh
```

**If port is busy:**
```bash
# Kill processes on ports
lsof -ti:8082 | xargs kill -9
lsof -ti:4200 | xargs kill -9
```

That's it! Just run `./start.sh` and wait.
