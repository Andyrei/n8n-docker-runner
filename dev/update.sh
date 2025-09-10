#!/bin/bash

echo "🔄 Updating n8n to latest version..."
echo ""

echo "1️⃣ Stopping services..."
docker compose down

echo ""
echo "2️⃣ Pulling latest n8n image..."
docker pull n8nio/n8n:latest

echo ""
echo "3️⃣ Starting services with updated image..."
docker compose up -d

echo ""
echo "✅ Update complete!"
echo "📊 n8n Interface: http://localhost:5678"
echo ""
echo "📋 Service Status:"
docker compose ps
