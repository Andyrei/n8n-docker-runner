#!/bin/bash

echo "🚀 Starting n8n Docker services..."
docker compose up -d

echo ""
echo "✅ Services started!"
echo "📊 n8n Interface: http://localhost:5678"
echo "🌐 ngrok Dashboard: http://localhost:4040"
echo ""
echo "📋 Service Status:"
docker compose ps
