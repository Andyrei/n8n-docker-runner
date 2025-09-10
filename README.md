# n8n Docker Runner

A Docker Compose setup for running n8n with PostgreSQL database and ngrok tunneling.

## 🚀 Quick Start

```bash
# Start all services
bash ./start.sh

# Stop all services
bash ./stop.sh

# Update n8n to latest version
bash ./update.sh

# View logs
bash ./logs.sh

# Check healtz
bash health-check.sh
```

## 📋 Services

- **n8n**: Automation platform (http://localhost:5678)
- **PostgreSQL**: Database for n8n
- **ngrok**: Tunneling service for webhooks (dashboard: http://localhost:4040)

## 🔧 Manual Commands

### Start services

```bash
docker compose up -d
```

### Stop services

```bash
docker compose down
```

### Update n8n

```bash
docker compose down
docker pull n8nio/n8n:latest
docker compose up -d
```

### Check status

```zsh
bash health-check.sh 
```

## 🐛 Troubleshooting

### n8n shows update required

- Run `./update.sh` to pull and restart with the latest image

### 📝 Notes

- Container names are set to avoid folder prefixes (postgres, n8n-tunneled, ngrok)
- Data persists in Docker volumes even when containers are recreated
- ngrok provides a stable public URL for webhooks
