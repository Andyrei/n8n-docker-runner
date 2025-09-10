#!/bin/bash

echo "🔍 n8n Docker Health Check"
echo "=========================="
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✅ $2${NC}"
    else
        echo -e "${RED}❌ $2${NC}"
    fi
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    echo -e "ℹ️  $1"
}

# Check if Docker is running
echo "1️⃣ Checking Docker..."
docker --version > /dev/null 2>&1
print_status $? "Docker is installed and running"

# Check if docker-compose.yaml exists
echo ""
echo "2️⃣ Checking configuration files..."
[ -f "docker-compose.yaml" ]
print_status $? "docker-compose.yaml exists"

[ -f "ngrok/ngrok.yaml" ]
print_status $? "ngrok/ngrok.yaml exists"

[ -f ".env" ]
if [ $? -eq 0 ]; then
    print_status 0 ".env file exists"
else
    print_warning ".env file missing (optional but recommended)"
fi

# Check container status
echo ""
echo "3️⃣ Checking container status..."
containers=$(docker compose ps --format "table {{.Name}}\t{{.Status}}" | tail -n +2)

if [ -z "$containers" ]; then
    print_status 1 "No containers are running"
    echo ""
    print_info "Run './start.sh' to start the services"
else
    echo "$containers" | while read line; do
        if [[ $line == *"Up"* ]]; then
            container_name=$(echo $line | awk '{print $1}')
            print_status 0 "$container_name is running"
        else
            container_name=$(echo $line | awk '{print $1}')
            print_status 1 "$container_name has issues"
        fi
    done
fi

# Check if services are accessible
echo ""
echo "4️⃣ Checking service accessibility..."

# Check n8n
curl -s http://localhost:5678 > /dev/null 2>&1
print_status $? "n8n is accessible on http://localhost:5678"

# Check ngrok dashboard
curl -s http://localhost:4040 > /dev/null 2>&1
print_status $? "ngrok dashboard is accessible on http://localhost:4040"

# Check PostgreSQL (from inside docker network)
docker compose exec -T postgres pg_isready -U ${POSTGRES_USER:-n8n} > /dev/null 2>&1
print_status $? "PostgreSQL database is ready"

# Check volumes
echo ""
echo "5️⃣ Checking Docker volumes..."
docker volume ls | grep -q "n8n_work_volume"
print_status $? "n8n work volume exists"

docker volume ls | grep -q "postgres_storage"
print_status $? "PostgreSQL storage volume exists"

# Check networks
echo ""
echo "6️⃣ Checking Docker networks..."
docker network ls | grep -q "n8n-network"
print_status $? "n8n network exists"

# Quick ngrok tunnel check
echo ""
echo "7️⃣ Checking ngrok tunnel..."
ngrok_api=$(curl -s http://localhost:4040/api/tunnels 2>/dev/null)
if [ $? -eq 0 ] && [ ! -z "$ngrok_api" ]; then
    public_url=$(echo "$ngrok_api" | grep -o '"public_url":"[^"]*' | cut -d'"' -f4 | head -n1)
    if [ ! -z "$public_url" ]; then
        print_status 0 "ngrok tunnel is active"
        print_info "Public URL: $public_url"
    else
        print_status 1 "ngrok tunnel not found"
    fi
else
    print_status 1 "Cannot connect to ngrok API"
fi

echo ""
echo "🎯 Quick Commands:"
echo "   Start:   ./start.sh"
echo "   Stop:    ./stop.sh"
echo "   Update:  ./update.sh"
echo "   Logs:    ./logs.sh"
echo ""
echo "🌐 Access URLs:"
echo "   n8n:     http://localhost:5678"
echo "   ngrok:   http://localhost:4040"
