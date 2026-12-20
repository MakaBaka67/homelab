# Remote access

Remote access goes through [Tailscale](https://tailscale.com/), a WireGuard-based mesh VPN, so services do not need to be published on the Internet.

## Why Tailscale

- Nothing has to listen on the public Internet, so there is nothing to scan or brute-force.
- Every device authenticates with its own identity; access can be revoked per device.
- Works behind the ISP's NAT without touching the ISP router.

## How it is used

| From | To | Use |
|---|---|---|
| Laptop (macOS) | Proxmox node | Web UI and SSH administration from anywhere |
| Phone | Self-hosted services | Daily use away from home |

## To review

- [ ] Key expiry enabled for every device except the server
- [ ] Access controls (ACLs) so only my own devices reach the management interfaces
- [ ] MagicDNS names instead of IPs
- [ ] SSH into the node with keys only
- [ ] Decide between per-device installs and a subnet router, and document it here
