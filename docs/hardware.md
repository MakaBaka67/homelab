# Hardware

## Compute

| Component | Details |
|---|---|
| Node | NiPoGi mini PC |
| CPU | Intel N95 (Alder Lake-N, 4 cores, ~15 W TDP) |
| RAM | 16 GB |
| System disk | 256 GB internal SSD (Proxmox + `local-lvm` for guests) |
| Backup disk | 1 TB external SSD (PBS datastore and `backups-ext`) |

Why this box: it idles at a few watts, it is silent and the N95 has enough power for a dozen light containers. The trade-off is RAM: 16 GB is the hard limit, so services run in **LXC containers** instead of VMs whenever possible.

## Network

| Device | Role |
|---|---|
| ISP fibre router | Internet uplink only |
| Huawei Wi-Fi AX3 (Wi-Fi 6) | Home router: gateway, DHCP and routing between VLANs |
| Tenda TEG1008M | 8-port managed gigabit switch, 802.1Q VLANs |

My own router sits behind the ISP router, so the home network and its VLANs do not depend on the ISP's firmware.

## Power and placement

- The node runs 24/7.
- *Planned:* a small UPS so the node can shut down cleanly during a power cut.
