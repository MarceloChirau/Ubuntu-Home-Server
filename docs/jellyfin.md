# Jellyfin – Self-Hosted Media Server

## Overview

Jellyfin is deployed using Docker Compose on the Ubuntu home server.

It provides a self-hosted media streaming platform, allowing movies, TV series and documentaries to be organised and streamed across supported devices on the home network.

## Docker Deployment

Jellyfin runs in its own Docker Compose project, located at:

`/home/marcelo/installing-jellyfin`

**Deployment configuration:**
- Image: `jellyfin/jellyfin:latest`
- Container port: 8096
- Host port: 8096
- Restart policy: `unless-stopped`
- Container user: UID 1000 / GID 1000

The application is accessible through its web interface on port 8096.

## Persistent Storage

Jellyfin uses Docker bind mounts to separate application data, cache and media storage.

| Host path | Container path | Purpose |
|---|---|---|
| `./config` | `/config` | Application configuration |
| `./cache` | `/cache` | Temporary cache data |
| `/mnt/ServerBackup/jellyfin` | `/media` | Media libraries (read-only) |

The media directory is mounted with the `:ro` option, allowing Jellyfin to read and stream media files without modifying the original files through this mount.

## External Storage

Media files are stored on an external 6 TB Seagate drive.

**Storage configuration:**
- Filesystem: ext4
- Mount point: `/mnt/ServerBackup`
- Media directory: `/mnt/ServerBackup/jellyfin`

The external drive is mounted on the Ubuntu host and made accessible to the Jellyfin container through a bind mount.

## Media Libraries

The Jellyfin server is organised into three libraries:

```text
jellyfin/
├── movies/
├── series/
└── documentaries/
```

Each library is managed separately within Jellyfin.

## Access and Streaming

Jellyfin is accessible through its web interface and supported client applications.

The server is used with:
- Web browsers
- Samsung Smart TV
- Other supported Jellyfin clients

The service can be accessed remotely through the private network established with Tailscale.

## Container Management

Useful commands:

| Command | Description |
|---|---|
| `docker ps` | Check whether Jellyfin is running |
| `docker logs installing-jellyfin-jellyfin-1` | View Jellyfin logs |
| `docker restart installing-jellyfin-jellyfin-1` | Restart the container |
| `docker stats` | Monitor container resource usage |

## Security and Permissions

Jellyfin runs using the host user's UID and GID (1000:1000).

The media directory is mounted read-only inside the container, providing an additional layer of protection for the original media files.
