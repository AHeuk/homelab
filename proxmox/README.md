# Proxmox notes

## Resource plan (32 GB RAM)

| Guest | Type | Cores | RAM | Disk |
|---|---|---|---|---|
| Proxmox host | – | – | 2 GB | ~30 GB |
| AdGuard Home | LXC | 1 | 512 MB | 4 GB |
| Tailscale | LXC | 1 | 256 MB | 4 GB |
| NAS (Samba) | LXC | 1 | 1 GB | 8 GB + data disk |
| Debian + Docker | VM | 4 | 12–16 GB | 64 GB + data disk |
| OPNsense | VM | 2 | 4 GB | 32 GB |
| Spare | – | – | ~6 GB | Home Assistant, test VMs |

Until the RAM upgrade (8 GB): skip OPNsense, give the Docker VM 5 GB, and add apps lightest first.
