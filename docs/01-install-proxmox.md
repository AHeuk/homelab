# Phase 1: Install Proxmox VE

## 1. Prepare (in Windows)

1. Back up anything you want to keep. The install **wipes the internal drive**.
2. Download the latest Proxmox VE ISO from proxmox.com.
3. Write it to a USB stick (8 GB+) with Rufus (choose **DD Image** mode) or balenaEtcher.
4. On the router, create a **DHCP address reservation** for the laptop, and note the IP and gateway.
   *(Keep these out of the repo.)*

## 2. BIOS (Acer: press F2 at the logo)

- **Main:** F12 Boot Menu → Enabled
- Intel Virtualization Technology / VT-d → Enabled (if listed)
- Secure Boot: leave on. If the USB won't boot, set a Supervisor Password and turn Secure Boot off.
- Plug in Ethernet. F10 to save.

## 3. Install

1. F12 at boot → pick the USB → **Install Proxmox VE (Graphical)**
2. Target disk: internal drive. **Options → ext4** (not ZFS: ZFS uses a lot of RAM)
3. Strong root password → save it in a password manager
4. Network:
   - Management interface: the one starting with **`en`** (wired), not `wl` (Wi-Fi)
   - Hostname: e.g. `pve.home.arpa`
   - IP: `<reserved-ip>/24`, gateway and DNS: `<router-ip>`
5. Remove the USB when done and reboot.

## 4. First login

Browse to `https://<server-ip>:8006` → user `root`, realm **Linux PAM**.
The certificate warning and the "No valid subscription" pop-up are both normal.

## 5. First setup

- [ ] **Updates → Repositories:** disable both *enterprise* repos, add **No-Subscription**, then Refresh → Upgrade
- [ ] **Ignore the lid:** run [`scripts/proxmox-lid-ignore.sh`](../scripts/proxmox-lid-ignore.sh)
- [ ] **Screen off after 60 s:** add `consoleblank=60` to `GRUB_CMDLINE_LINUX_DEFAULT` in `/etc/default/grub`, run `update-grub`, then reboot
- [ ] Keep the laptop on a hard surface with the vents clear
