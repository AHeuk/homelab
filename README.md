# 🏠 homelab

My home lab, built on an old gaming laptop running **Proxmox VE**.
This repo holds my notes, scripts and `docker-compose` files as I build it.

> 🔒 **No secrets here.** Passwords, keys and real network details stay on the server.
> IP addresses in this repo are placeholders (like `192.168.x.x` or `10.0.10.x`).

## Hardware

| Part | Details |
|---|---|
| Laptop | Acer Nitro 5 (AN515-55) |
| CPU | Intel Core i5-10300H: 4 cores / 8 threads, Intel UHD graphics (Quick Sync) |
| RAM | 8 GB → upgrading to 32 GB (2 × 16 GB DDR4 SO-DIMM) |
| Network | Built-in gigabit Ethernet (Proxmox needs wired, not Wi-Fi) |
| Storage | Internal NVMe for Proxmox + VMs, external USB drive for backups |

## Plan

| What | Type | Purpose |
|---|---|---|
| Proxmox VE | host | Runs everything below |
| AdGuard Home | LXC | Network-wide ad and tracker blocking |
| Tailscale | LXC | Secure remote access (no port forwarding) |
| NAS (Samba) | LXC | Network file shares |
| Debian + Docker | VM | Apps, managed with Dockge or Portainer |
| OPNsense | VM | Firewall / router (later phase) |

**Docker apps:** Uptime Kuma · Vaultwarden · Jellyfin · Immich · Paperless-ngx

## Roadmap

- [ ] **Phase 1:** RAM upgrade, install Proxmox ([guide](docs/01-install-proxmox.md))
- [ ] **Phase 2:** Core containers: Tailscale, AdGuard Home
- [ ] **Phase 3:** NAS and backups
- [ ] **Phase 4:** Docker VM and apps
- [ ] **Phase 5:** OPNsense firewall: practice network first, then switchover, then VLANs

See [docs/network.md](docs/network.md) for the network design.

## Repo layout

```
docs/       Notes and step-by-step guides
scripts/    Helper scripts for Proxmox and the VMs
proxmox/    Proxmox notes: container and VM settings
docker/     docker-compose files, one folder per app
```

## Security basics

- No port forwarding: remote access goes through Tailscale only.
- Secrets live in `.env` files on the server. Only `.env.example` templates are committed.
- Backups follow 3-2-1: 3 copies, 2 kinds of storage, 1 off-site.
