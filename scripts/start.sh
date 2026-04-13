#!/bin/bash
# Start script for LOD Telnet BBS
# Based on docker-dos-bbs approach

set -e

echo "========================================"
echo "Land of Devastation Telnet BBS"
echo "========================================"
echo "Starting DOSBox with telnet server..."
echo ""

# Set environment variables for headless operation
export SDL_VIDEODRIVER=dummy
export SDL_AUDIODRIVER=disk
export DISPLAY=:99

# Start X virtual framebuffer for DOSBox
echo "Starting X virtual framebuffer..."
Xvfb :99 -screen 0 1024x768x24 > /tmp/xvfb.log 2>&1 &
XVFB_PID=$!

# Wait for Xvfb to start
sleep 2

# Check if Xvfb is running
if ! kill -0 $XVFB_PID 2>/dev/null; then
    echo "ERROR: Xvfb failed to start"
    cat /tmp/xvfb.log
    exit 1
fi

echo "Xvfb started with PID: $XVFB_PID"

# Create named pipes for input/output (optional, for debugging)
INPUT_PIPE=/tmp/dosbox-input
OUTPUT_PIPE=/tmp/dosbox-output
rm -f $INPUT_PIPE $OUTPUT_PIPE
mkfifo $INPUT_PIPE $OUTPUT_PIPE

echo "Starting DOSBox with telnet server on port 2300..."
echo "Configuration: /app/config/dosbox.conf"

# Start DOSBox in background with telnet server
dosbox \
    -conf /app/config/dosbox.conf \
    -exit \
    > $OUTPUT_PIPE 2>&1 &
DOSBOX_PID=$!

echo "DOSBox started with PID: $DOSBOX_PID"

# Monitor DOSBox output (for debugging)
tail -f $OUTPUT_PIPE &
TAIL_PID=$!

# Function to cleanup on exit
cleanup() {
    echo "Cleaning up..."
    kill $TAIL_PID 2>/dev/null || true
    kill $DOSBOX_PID 2>/dev/null || true
    kill $XVFB_PID 2>/dev/null || true
    rm -f $INPUT_PIPE $OUTPUT_PIPE
    exit 0
}

# Trap signals
trap cleanup SIGINT SIGTERM

echo ""
echo "========================================"
echo "LOD Telnet BBS is running!"
echo ""
echo "Connect via:"
echo "  Telnet: telnet localhost 2300"
echo "  Web: http://localhost:3001 (with API gateway)"
echo ""
echo "In the game, type: GAME.EXE /l"
echo "========================================"
echo ""
echo "Press Ctrl+C to stop..."

# Wait for DOSBox to exit
wait $DOSBOX_PID

echo "DOSBox exited, cleaning up..."
cleanup