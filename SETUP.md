# Setup Guide for LOD Telnet BBS

## Prerequisites

1. **Docker & Docker Compose**
   ```bash
   # Install Docker Desktop or Docker Engine + Docker Compose
   ```

2. **LOD Game Files**
   - Download from: http://www.landofdev.com/classic/
   - Required files: LOD511A.ZIP, LOD511B.ZIP, lodfix1.zip
   - Extract to `game-files/` directory

3. **Git** (optional, for version control)

## Quick Start

### 1. Clone or Create Project
```bash
# Option A: Clone this repository
git clone https://github.com/yourusername/lod-telnet-bbs.git
cd lod-telnet-bbs

# Option B: Use the created directory
cd /path/to/lod-telnet-bbs
```

### 2. Add Game Files
```bash
# Create game-files directory if it doesn't exist
mkdir -p game-files

# Copy your LOD game files to game-files/
# Should include: GAME.EXE, GAME.CTL, GAME.DEF, etc.
```

### 3. Test the Setup
```bash
# Make test script executable
chmod +x scripts/test-telnet.sh

# Run test
./scripts/test-telnet.sh
```

### 4. Start the Full Stack
```bash
# Build and start all services
docker-compose up --build

# Or run in background
docker-compose up -d --build
```

### 5. Connect and Play
- **Telnet:** `telnet localhost 2300`
- **Web Terminal:** http://localhost:3001
- **API:** http://localhost:3000/health

In the terminal, type:
```
GAME.EXE /l
```

## Game Files Setup

### Required Files
Place these in the `game-files/` directory:

1. **Essential:**
   - `GAME.EXE` - Main executable
   - `GAME.CTL` - Configuration file
   - `GAME.DEF` - Game dataset
   - `GAME.OVR` - Overlay file

2. **Optional but recommended:**
   - SVGA graphics files (.SV? files)
   - Sound files
   - Documentation

### Downloading Game Files
```bash
# Create download script
cat > download-lod.sh << 'EOF'
#!/bin/bash
mkdir -p game-files
cd game-files
curl -L -o LOD511A.ZIP "http://www.landofdev.com/classic/lod511a.zip"
curl -L -o LOD511B.ZIP "http://www.landofdev.com/classic/lod511b.zip"
curl -L -o lodfix1.zip "http://www.landofdev.com/classic/lodfix1.zip"
unzip -q LOD511A.ZIP
unzip -q LOD511B.ZIP
unzip -q lodfix1.zip
rm -f *.ZIP *.zip
EOF

chmod +x download-lod.sh
./download-lod.sh
```

## Configuration

### DOSBox Configuration
Edit `config/dosbox.conf` for:
- **Graphics settings:** Change `machine = svga_s3` for different graphics
- **Memory:** Adjust `memsize = 32` (in MB)
- **Telnet port:** Change `serial1 = nullmodem telnet:2300:0`

### Game Configuration
Edit `game-files/GAME.CTL` for:
- BBS door settings
- User limits
- Game options

## Development

### Project Structure
```
lod-telnet-bbs/
├── Dockerfile              # DOSBox with telnet
├── docker-compose.yml      # Full stack
├── game-files/            # LOD game files
├── config/                # Configuration
│   └── dosbox.conf       # DOSBox settings
├── scripts/              # Utility scripts
├── api-gateway/          # WebSocket/Telnet API
├── web-terminal/         # Web interface
└── docs/                 # Documentation
```

### Building Components Separately

#### DOSBox Telnet Server
```bash
cd /path/to/lod-telnet-bbs
docker build -t lod-dosbox .
docker run -p 2300:2300 lod-dosbox
```

#### API Gateway
```bash
cd api-gateway
npm install
npm start
```

#### Web Terminal
```bash
cd web-terminal
npm install
npm start
```

## Troubleshooting

### Common Issues

1. **"GAME.EXE not found"**
   - Check `game-files/` directory contains LOD files
   - Verify file permissions

2. **Telnet connection refused**
   - Check if container is running: `docker-compose ps`
   - Check logs: `docker-compose logs dosbox-telnet`
   - Verify port 2300 is available

3. **DOSBox crashes on startup**
   - Check Xvfb is working in container
   - Review `config/dosbox.conf` settings
   - Check available memory

4. **Game doesn't start**
   - Try different command: `GAME.EXE /l /MONO`
   - Check if game files are complete
   - Review DOSBox logs

### Logs and Debugging
```bash
# View all logs
docker-compose logs -f

# View specific service logs
docker-compose logs dosbox-telnet
docker-compose logs api-gateway
docker-compose logs web-terminal

# Enter container for debugging
docker-compose exec dosbox-telnet sh
```

## Deployment

### Production
```bash
# Build production images
docker-compose -f docker-compose.prod.yml build

# Deploy with Docker Swarm
docker stack deploy -c docker-compose.prod.yml lod-bbs

# Or with Kubernetes
kubectl apply -f k8s/
```

### Environment Variables
Set in `.env` file or Docker Compose:
```env
TELNET_PORT=2300
API_PORT=3000
WEB_PORT=3001
```

## Next Steps

1. **Customize BBS welcome message** in `config/dosbox.conf`
2. **Add more BBS features** (user system, menus, etc.)
3. **Implement game state tracking** in API gateway
4. **Add web interface enhancements** (ANSI art, themes, etc.)
5. **Set up monitoring** (Prometheus, Grafana)

## Support

- Issues: https://github.com/yourusername/lod-telnet-bbs/issues
- Documentation: https://github.com/yourusername/lod-telnet-bbs/wiki
- Community: Discord/Matrix channel (TBD)