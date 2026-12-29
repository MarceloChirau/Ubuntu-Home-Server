# Pi-hole – Network-Wide DNS Filtering

## Overview

Pi-hole is installed directly on the Ubuntu host and provides DNS-based network-wide ad and tracker blocking.

Instead of configuring ad blocking separately on every device, the home router directs network DNS requests to Pi-hole.

Pi-hole checks requested domains against its configured blocklists and filtering rules before allowing or blocking DNS resolution.

## Installation and Configuration

Pi-hole runs as a native Ubuntu service rather than inside a Docker container.

**Installation details:**
- Pi-hole Core: 6.7
- Web Interface: 6.6.2
- FTL: 6.9.1
- System service: `pihole-FTL`
- DNS port: 53
- Blocking status: Enabled

The router is configured to use the Ubuntu server as its DNS server, allowing connected devices to benefit from network-wide DNS filtering.

## How DNS Filtering Works

When a device requests access to a domain, the DNS request is handled by Pi-hole.

The general process is:

1. A device requests the IP address associated with a domain.
2. The request reaches Pi-hole through the home network.
3. Pi-hole checks the domain against its configured blocklists and filtering rules.
4. If the domain is allowed, Pi-hole forwards the DNS query to its configured upstream resolver.
5. If the domain is blocked, Pi-hole prevents normal DNS resolution for that request.

This helps block advertising, tracking and other unwanted domains across the network.

## DNS Service

Pi-hole FTL listens on port 53 using:

- UDP over IPv4
- TCP over IPv4
- UDP over IPv6
- TCP over IPv6

This allows Pi-hole to handle DNS requests from devices using both IP protocols.

## Service Management

Pi-hole runs as a systemd service on Ubuntu.

Useful commands:

| Command | Description |
|---|---|
| `systemctl status pihole-FTL` | Check the Pi-hole service status |
| `sudo systemctl restart pihole-FTL` | Restart the service |
| `pihole status` | Check DNS and blocking status |
| `pihole -v` | Display installed component versions |
| `pihole -q example.com` | Check a domain against Pi-hole's lists |

## Network Integration

Pi-hole is integrated with the home router as the network's DNS filtering service.

This means individual devices do not need separate ad-blocking software to benefit from the configured DNS blocklists.

Pi-hole also provides a web dashboard for monitoring DNS queries, blocked domains and network activity.

## Security Considerations

Pi-hole is intended for use within the private home network.

The DNS service is not publicly exposed as an internet-facing resolver.

Private network addresses and administrative credentials are intentionally excluded from this documentation.
