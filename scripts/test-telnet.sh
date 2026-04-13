#!/bin/bash
# Test script for LOD Telnet BBS

set -e

echo "========================================"
echo "Testing LOD Telnet BBS Setup"
echo "========================================"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "ERROR: Docker is not running"
    exit 1
fi

echo "✓ Docker is running"

# Check if game files exist
if [ ! -f "game-files/GAME.EXE" ]; then
    echo "ERROR: GAME.EXE not found in game-files/"
    echo "Please copy LOD game files to game-files/"
    exit 1
fi

echo "✓ Game files found:"
ls -la game-files/GAME.*

# Build the Docker image
echo ""
echo "Building Docker image..."
docker build -t lod-telnet-bbs .

# Run a test container
echo ""
echo "Starting test container..."
docker run -d \
    --name lod-test \
    -p 2300:2300 \
    -v "$(pwd)/game-files:/app/game-files:ro" \
    lod-telnet-bbs

echo "Container started. Waiting for telnet server..."
sleep 5

# Test telnet connection
echo ""
echo "Testing telnet connection..."
if nc -z localhost 2300; then
    echo "✓ Telnet server is running on port 2300"
else
    echo "✗ Telnet server not responding"
    docker logs lod-test
    docker rm -f lod-test
    exit 1
fi

# Test with actual telnet client (if available)
echo ""
echo "Testing with telnet client..."
echo "Type 'GAME.EXE /l' and press Enter to test"
echo "Press Ctrl+] then 'quit' to exit telnet"
echo ""
echo "Starting telnet test (10 second timeout)..."
timeout 10 telnet localhost 2300 || true

# Cleanup
echo ""
echo "Cleaning up..."
docker rm -f lod-test

echo ""
echo "========================================"
echo "Test completed successfully!"
echo "Next steps:"
echo "1. Run: docker-compose up --build"
echo "2. Connect via: telnet localhost 2300"
echo "3. Type: GAME.EXE /l"
echo "========================================"