#!/bin/bash

echo "📜 Docker Compose Logs"
echo "======================"
echo ""

if [ -z "$1" ]; then
    echo "Showing logs for all services (use Ctrl+C to exit):"
    docker compose logs -f
else
    echo "Showing logs for service: $1"
    docker compose logs -f "$1"
fi
