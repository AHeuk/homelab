# Network design

All addresses are placeholders.

## Now

```
ISP modem → Mesh Wi-Fi router ~~~ 2 mesh satellites
                   └→ Proxmox laptop (reserved IP)
```

The mesh router handles routing, DHCP and the basic firewall.
The server gets a fixed address via a DHCP reservation on the router.

## Later: OPNsense as the hub

```
ISP modem → USB Ethernet adapter ┐
                                 Laptop: OPNsense VM
                built-in port ───┘
                       └→ managed switch ─┬→ mesh router (AP mode) ~~~ satellites
                                          ├→ wired devices
                                          └→ VLAN-capable AP for IoT / guests (optional)
```

### Planned VLANs (example ranges)

| VLAN | Name | Subnet | Purpose |
|---|---|---|---|
| 10 | Trusted | 10.0.10.0/24 | PCs, phones |
| 20 | IoT | 10.0.20.0/24 | Smart-home devices: internet only |
| 30 | Guests | 10.0.30.0/24 | Guest Wi-Fi: internet only |
| 40 | Servers | 10.0.40.0/24 | Proxmox, containers, VMs |

The OPNsense ranges are deliberately different from the mesh router's default `192.168.1.0/24`,
so the practice network (behind the current router) doesn't clash.

### Switchover checklist

- [ ] OPNsense stable on the practice network
- [ ] Mesh router config saved, ready to plug back in as a fallback
- [ ] Mesh router switched to AP mode
- [ ] Power-cycle the ISP modem so it accepts the new device
- [ ] Proxmox host has **no IP** on the WAN bridge
