# BTC Miner x86_64 Container

> **Experimental software:** This repository packages an experimental BTC mining project for testing and development. It is not production-ready.

Single-service amd64 Docker packaging for the experimental Stratum V2 CPU miner observed in one representative running container on Serenity Proxmox LXC 100. The source LXC hosted a 250-worker stack; this repository intentionally contains only one reusable service.

The repository uses the btcminer-sv2 0.1.1-7 amd64 package and the LAN bridge/entrypoint used by the selected container. It does **not** copy the container's settings volume, environment file, live endpoint, worker identity, container address, logs, or the 250-service Compose file. The running LXC and mining workload were left unchanged.

## CPU limit observed

The selected running Docker container reported NanoCpus=25000000, which is a hard ceiling of **0.025 CPU**, or **2.5% of one logical CPU core**. This is a maximum, not reserved CPU time.

Proxmox CT 100 is configured with cores=10 and cpulimit=10, a maximum allocation of ten logical CPU cores. One service capped at 0.025 CPU can use at most 0.25% of that ten-core guest budget. The Compose file reproduces the per-container cap by default and allows an explicit override through BTCMINER_CPU_LIMIT.

## Included

- One amd64 miner service, not a 250-worker fleet
- Sanitized amd64 Debian package artifact, with original MIT copyright preserved
- Dockerfile, entrypoint and LAN-restricted dashboard/telemetry bridge
- Compose file attached to a pre-created external Docker network
- .env.example with no live settings or addresses
- CPU-limit evidence and licensing scope documented here

The Debian package's embedded deployment README and maintainer metadata were sanitized before bundling. The miner executable and dashboard executable hashes match the selected live container; the bridge overlay also matches the live container. See THIRD_PARTY_NOTICES.md and SHA256SUMS.

## Requirements

- Docker Engine and Docker Compose on Linux amd64
- A pre-created Docker network with IPAM that provides the required layer-2 path
- A reserved, unused container IP on that network
- A reachable Stratum V2/JDC endpoint
- A unique worker identity

This repository does not create VLANs, bridges, routing, firewall rules, or the external Docker network. Configure those separately for your own host.

## Configure and run

1. Copy .env.example to .env.
2. Set the external network name, a reserved container IP, your endpoint, a unique worker name, and the exact trusted dashboard CIDRs.
3. Review the resolved configuration. Mining autostart defaults to **false**.

Run docker compose config, then start with docker compose up -d --build and inspect docker compose ps.

The dashboard bridge listens on container port 8088. The Compose file does not publish that port on the Docker host. Allow only specific trusted clients in BTCMINER_BRIDGE_ALLOWED_CLIENT_CIDRS; the bridge has no password authentication. Keep the telemetry-only client list separate where appropriate. Do not expose this control API publicly.

The named miner-data volume stores endpoint, worker, and autostart settings. Keep the volume local; never copy live settings into this repository.

## License

The root PolyForm Noncommercial License 1.0.0 applies to the Docker packaging and documentation authored for this repository. The bundled miner package and package-origin files retain their separate MIT copyright and license; see THIRD_PARTY_NOTICES.md.
