# Ubuntu Home Server

A self-hosted home server built with Ubuntu Linux and Docker, providing media streaming, network-wide DNS filtering, containerised applications and secure remote access.

This project documents the setup, configuration and management of my personal home server, including its infrastructure, services and networking.

## Architecture

![Home Server Architecture](architecture/architecture.png)

## Hardware & Operating System

| Component | Configuration |
|---|---|
| Hardware | Lenovo ThinkCentre M720q |
| Processor | Intel Core i7 |
| Operating System | Ubuntu 26.04 LTS |
| Storage | External 6 TB Seagate drive |
| Container Platform | Docker Engine |
| Container Management | Docker Compose |

## Services

### Network & DNS

**Pi-hole**
- Network-wide DNS-based ad and tracker blocking.
- Runs natively on Ubuntu.
- Integrated with the home router as the network DNS resolver.

### Docker Applications

| Application | Purpose |
|---|---|
| Jellyfin | Self-hosted media streaming |
| qBittorrent | Download management |
| Radarr | Movie library management |
| Sonarr | TV series management |
| Prowlarr | Indexer management |
| Seerr | Media request management |

Applications are managed using Docker Compose.

### Storage

An external 6 TB drive is used for media storage.

Jellyfin media libraries are organised into:

- Movies
- Series
- Documentaries

The drive is mounted on the Ubuntu host and accessed by the relevant Docker containers.

## Networking & Remote Access

- Wi-Fi connection to the home network.
- DHCP reservation for consistent local addressing.
- SSH for remote server administration.
- Tailscale for secure private connectivity between trusted devices.
- Pi-hole integrated with the home network for DNS filtering.

Server services are accessed through the private network rather than being directly exposed to the public internet.

## Documentation

Detailed configuration notes:

- [Docker](docs/docker.md)
- [Pi-hole](docs/pihole.md)
- [Jellyfin](docs/jellyfin.md)
- [Networking](docs/networking.md)

## Goals & Learning

This project is also part of my practical learning journey with Linux system administration and self-hosted infrastructure.

Areas explored include:

- Linux administration and command-line operations.
- Docker and container orchestration with Compose.
- Networking, DNS, DHCP and SSH.
- System services and process management.
- Storage management and filesystem mounting.
- Remote access using Tailscale.

## Project Status

**Active project.**

The server is operational, and its configuration and documentation will continue to evolve as new services and improvements are introduced.

## Architecture

![Home Server Architecture](<architecture/Home Server Architecture Infographic.png>)
