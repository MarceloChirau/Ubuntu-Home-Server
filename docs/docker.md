# Docker Infrastructure

## Overview

Docker is used to deploy and manage containerised applications on the Ubuntu home server.

Docker Compose manages multiple services through a single YAML configuration file, making it easier to configure, start, stop and maintain the applications.

**Docker setup:**
- Docker Engine
- Docker Compose
- LinuxServer container images
- Persistent storage through bind mounts
- Automatic container restart policies

## Media Management Stack

The media management stack is located in:

`/home/marcelo/media-stack`

The stack consists of five services:

| Service | Purpose | Port |
|---|---|---|
| qBittorrent | Torrent download client | 8081 |
| Radarr | Movie management | 7878 |
| Sonarr | TV series management | 8989 |
| Prowlarr | Indexer management | 9696 |
| Seerr | Media request management | 5055 |

Each application runs in its own container.

### Docker Compose Configuration

The services are defined in `compose.yaml`.

Each service specifies:
- Container image
- Container name
- Environment variables
- Persistent storage
- Network port mappings
- Restart policy

### Persistent Storage

Application configuration files are stored on the Ubuntu system using bind mounts.

Example:

`./config/radarr:/config`

This maps the Radarr configuration directory on the host to `/config` inside the container.

Media and download storage is located on an external 6 TB Seagate drive mounted at:

`/mnt/ServerBackup`

The applications access this storage through:

`/mnt/ServerBackup:/data`

This allows multiple containers to access the same media and download directories.

### Environment Variables

The containers use environment variables to configure their runtime environments.

Examples include:

- `PUID=1000` — Linux user ID used by LinuxServer containers.
- `PGID=1000` — Linux group ID used by LinuxServer containers.
- `TZ=Europe/Zagreb` — Sets the container timezone.
- `WEBUI_PORT=8081` — Configures the qBittorrent web interface.
- `TORRENTING_PORT=6881` — Configures the torrent communication port.

PUID and PGID help align container file permissions with the host Linux user.

### Container Lifecycle

The services use:

`restart: unless-stopped`

This instructs Docker to restart containers automatically after failures or Docker daemon restarts, unless they have been explicitly stopped.

Seerr additionally uses:

`init: true`

This enables a small init process inside the container to handle process signals and reap terminated child processes.

## Jellyfin

Jellyfin runs separately from the media management stack in its own Docker Compose project.

It provides the media streaming interface and accesses the media libraries stored on the external drive.

## Useful Docker Commands

| Command | Description |
|---|---|
| `docker ps` | List running containers |
| `docker ps -a` | List all containers |
| `docker compose up -d` | Start services in the background |
| `docker compose down` | Stop and remove project containers and networks |
| `docker compose restart` | Restart project services |
| `docker logs CONTAINER` | Display container logs |
| `docker inspect CONTAINER` | Display detailed container information |
| `docker stats` | Display live container resource usage |

## Project Structure

```text
media-stack/
├── compose.yaml
└── config/
    ├── qbittorrent/
    ├── radarr/
    ├── sonarr/
    ├── prowlarr/
    └── seerr/
```

The configuration directories persist independently of the container lifecycle.

This makes it possible to recreate containers without losing application settings.
