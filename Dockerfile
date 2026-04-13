# LOD Telnet BBS - DOSBox with Land of Devastation
# Based on docker-dos-bbs approach

FROM alpine:latest

# Install DOSBox and dependencies
RUN apk add --no-cache \
    dosbox-staging \
    dumb-init \
    xvfb-run \
    netcat-openbsd \
    bash \
    curl \
    && rm -rf /var/cache/apk/*

# Create directories
RUN mkdir -p /app/game-files /app/config /app/scripts

# Copy game files (will be mounted as volume in development)
COPY game-files/ /app/game-files/

# Copy configuration and scripts
COPY config/dosbox.conf /app/config/dosbox.conf
COPY scripts/start.sh /app/scripts/start.sh
COPY scripts/wait-for-it.sh /app/scripts/wait-for-it.sh

# Set permissions
RUN chmod +x /app/scripts/*.sh

# Create dosbox user
RUN adduser -D -u 1000 dosbox \
    && chown -R dosbox:dosbox /app

# Switch to dosbox user
USER dosbox

# Working directory
WORKDIR /app

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD nc -z localhost 2300 || exit 1

# Expose telnet port
EXPOSE 2300

# Use dumb-init for proper signal handling
ENTRYPOINT ["dumb-init", "--"]

# Start script
CMD ["/app/scripts/start.sh"]