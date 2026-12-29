# Installation & Setup

This document describes the installation and initial configuration of the Ubuntu home server.

## 1. Ubuntu Installation

### Hardware

- Device: Lenovo ThinkCentre M720q
- Processor: Intel Core i7

### Installation Process

Ubuntu Desktop 26.04.1 LTS was installed using a bootable USB drive.

Installation steps:

1. Download the Ubuntu Desktop ISO.
2. Create a bootable USB using balenaEtcher.
3. Boot the Lenovo using the F12 boot menu.
4. Start the Ubuntu installer.
5. Select the option to erase the existing disk and install Ubuntu.
6. Create the administrator user account.
7. Complete the installation and restart the system.

Disk encryption was not enabled during installation.

Ubuntu Desktop was selected instead of Ubuntu Server to provide a graphical desktop environment alongside server functionality.

## 2. Initial Server Configuration

After installation:

- Configured the server hostname.
- Created the main Linux user account.
- Connected the server to the home Wi-Fi network.
- Configured remote administration through SSH.
- Disabled automatic system suspension to keep services available.

## 3. External Storage

An external 6 TB Seagate Expansion Desk drive was prepared using the ext4 filesystem.

The drive is mounted at:

`/mnt/ServerBackup`

The mount is configured persistently through `/etc/fstab`.

Main storage structure:

```text
/mnt/ServerBackup/
├── downloads/
│   ├── complete/
│   │   ├── movies/
│   │   ├── series/
│   │   └── documentaries/
│   └── incomplete/
└── jellyfin/
    ├── movies/
    ├── series/
    └── documentaries/
```

## 4. Docker Installation

Docker Engine and Docker Compose were installed on Ubuntu.

Docker is used to run and manage containerised applications.

The media stack is maintained in:

`/home/marcelo/media-stack`

Applications are configured using Docker Compose.

## 5. Pi-hole Installation

Pi-hole was installed directly on Ubuntu rather than inside a Docker container.

It operates as a network-wide DNS filtering service.

The home router is configured to use Pi-hole as its DNS resolver.

Service name:

`pihole-FTL`

Verification commands:

```bash
systemctl status pihole-FTL
pihole -v
sudo pihole status
```

## 6. Jellyfin Deployment

Jellyfin was deployed using Docker Compose.

Project directory:

`~/installing-jellyfin`

The container uses persistent configuration and cache directories.

The media directory is mounted read-only inside the container:

`/mnt/ServerBackup/jellyfin:/media:ro`

Jellyfin is accessible through port `8096`.

## 7. Remote Access

Tailscale was installed to provide private connectivity between the home server and trusted devices.

SSH is used for remote administration.

Tailscale allows access to the server when connected devices are outside the home network, without requiring direct public exposure of server services.

## 8. Result

The initial setup provides a working Ubuntu-based home server with:

- Linux system administration.
- Docker container management.
- Network-wide DNS filtering.
- Self-hosted media streaming.
- External storage management.
- Secure private remote connectivity.

