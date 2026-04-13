# LOD Telnet BBS

A Docker-based BBS system for playing Land of Devastation (LOD) via telnet/websocket.

## Overview

This project provides a modern way to play the classic BBS game "Land of Devastation" through a web interface. It combines:

- **DOSBox** for authentic DOS emulation
- **Telnet server** for BBS-style access  
- **WebSocket API** for modern web clients
- **Docker** for easy deployment

## Architecture

```
Web Browser ↔ WebSocket ↔ API Gateway ↔ Telnet ↔ DOSBox/BBS ↔ LOD Game
```

## Features

- ✅ Authentic DOSBox emulation
- ✅ Telnet interface (traditional BBS access)
- ✅ WebSocket API (modern web access)
- ✅ Multi-user support
- ✅ Session management
- ✅ ANSI art support
- ✅ Easy Docker deployment

## Quick Start

### 1. Clone and Build
```bash
git clone https://github.com/yourusername/lod-telnet-bbs.git
cd lod-telnet-bbs
docker-compose up --build
```

### 2. Access the Game
- **Web Terminal:** http://localhost:3001
- **Telnet:** `telnet localhost 2300`
- **API:** http://localhost:3000/health

### 3. Play LOD
1. Connect via web or telnet
2. Type `GAME.EXE /l` to start Land of Devastation
3. Enjoy the classic BBS RPG!

## Project Structure

```
lod-telnet-bbs/
├── Dockerfile              # DOSBox with telnet server
├── docker-compose.yml      # Full stack (DOSBox + API + Web)
├── game-files/            # LOD game files
│   ├── GAME.EXE
│   ├── GAME.CTL
│   ├── GAME.DEF
│   └── ...
├── config/                # Configuration files
│   ├── dosbox.conf       # DOSBox configuration
│   └── bbs-config/       # BBS configuration
├── scripts/              # Setup and utility scripts
├── api-gateway/          # WebSocket/Telnet API
├── web-terminal/         # Web interface
└── docs/                 # Documentation
```

## Components

### 1. DOSBox Telnet Server
- Runs DOSBox with nullmodem telnet server
- Mounts LOD game files
- Auto-starts LOD in local mode

### 2. Telnet API Gateway
- Node.js server connecting to DOSBox telnet
- WebSocket interface for web clients
- Session management
- ANSI parsing

### 3. Web Terminal
- Browser-based terminal interface
- ANSI art rendering
- Keyboard input
- Session management

## Configuration

### DOSBox Configuration
See `config/dosbox.conf` for:
- Graphics settings (SVGA for LOD)
- Memory allocation (16MB+)
- Telnet server settings
- Sound configuration

### Game Configuration
- `GAME.CTL`: BBS door configuration
- `/l` flag: Local mode (no BBS required)
- Various graphics modes supported

## Development

### Prerequisites
- Docker & Docker Compose
- Node.js 18+ (for API development)
- Git

### Building
```bash
# Build all containers
docker-compose build

# Start the system
docker-compose up -d

# View logs
docker-compose logs -f
```

### Testing
```bash
# Test telnet connection
telnet localhost 2300

# Test API
curl http://localhost:3000/health

# Test web interface
open http://localhost:3001
```

## Deployment

### Production
```bash
# Build production images
docker-compose -f docker-compose.prod.yml build

# Deploy with Traefik
docker stack deploy -c docker-compose.prod.yml lod-bbs
```

### Kubernetes
```bash
# Apply Kubernetes manifests
kubectl apply -f k8s/
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make changes and test
4. Submit a pull request

## License

MIT License - see LICENSE file

## Acknowledgments

- Original Land of Devastation by SMBaker
- DOSBox and DOSBox-X teams
- docker-bbs-renegade project for inspiration
- BBS community for preserving gaming history

## Support

- Issues: https://github.com/yourusername/lod-telnet-bbs/issues
- Discussions: https://github.com/yourusername/lod-telnet-bbs/discussions
- Wiki: https://github.com/yourusername/lod-telnet-bbs/wiki