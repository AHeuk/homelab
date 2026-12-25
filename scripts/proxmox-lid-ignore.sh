#!/usr/bin/env bash
# Keep the Proxmox laptop running when the lid is closed.
# Run on the Proxmox host as root:  bash proxmox-lid-ignore.sh
set -euo pipefail

mkdir -p /etc/systemd/logind.conf.d
cat > /etc/systemd/logind.conf.d/lid.conf <<'CONF'
[Login]
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
HandleLidSwitchDocked=ignore
CONF

systemctl restart systemd-logind
echo "Done: closing the lid will no longer suspend this machine."
