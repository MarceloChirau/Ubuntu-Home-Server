# Networking

## Overview

The home server operates on a private home network and uses Tailscale for secure remote access.

It is not directly exposed to the public internet.

## Local Network

The server connects to the home network through its built-in Wi-Fi adapter.

- Network interface: `wlp2s0`
- Connection: Wi-Fi
- Address assignment: DHCP
- Subnet: `192.168.1.0/24`
- Default gateway: Home router

A DHCP reservation is configured on the router to keep the server's local IP address consistent.

## DNS

Pi-hole runs on the server and provides DNS-based ad and tracker blocking for the home network.

The router is configured to use the server as its DNS resolver.

## Remote Access

SSH is used for remote administration from the MacBook.

Tailscale provides private network connectivity between the server and trusted devices, including the MacBook and iPhone.

This allows access to server services while away from the home network without exposing their ports directly to the public internet.

## Docker Networking

Docker creates virtual bridge networks for container communication.

Containers use these networks to communicate with each other and expose selected application ports to the host.

## Network Security

- Server services are accessed through the private home network or Tailscale.
- No direct public port forwarding is required for remote administration.
- Private IP addresses and device-specific information are excluded from this public documentation.
