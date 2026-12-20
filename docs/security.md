# Security

Hardening checklist for the homelab. ✅ done · ⬜ to do / to review.

## Proxmox host

- ⬜ Management interface only reachable from the management VLAN and Tailscale
- ⬜ SSH with keys only (`PasswordAuthentication no`)
- ⬜ Two-factor authentication (TOTP) for the web UI
- ⬜ Separate admin user instead of daily use of `root@pam`
- ⬜ Proxmox firewall enabled at datacenter level with a default-deny input policy
- ⬜ `fail2ban` watching the web UI and SSH logs

## Containers

- ✅ One service per container: a compromise stays contained
- ⬜ All containers unprivileged (review the ones migrated from CasaOS)
- ⬜ Regular updates with [`lxc-update-all.sh`](../scripts/lxc-update-all.sh)
- ⬜ Each container placed in its VLAN ([network.md](network.md))
- ⬜ Resource limits reviewed so one service cannot starve the rest

## Network

- ✅ Remote access through Tailscale ([remote-access.md](remote-access.md))
- ✅ IoT and guests on their own VLANs
- ✅ Network-wide DNS filtering with AdGuard Home
- ⬜ No port forwarding on the router (verify and keep it that way)
- ⬜ Inter-VLAN firewall rules implemented and tested
- ⬜ Router and switch admin pages only reachable from VLAN 10

## Secrets

- ✅ No secrets in this repository: `.gitignore` rules and a secret scan in CI
- ⬜ Vaultwarden as the single place for every credential
- ⬜ Vaultwarden data encrypted and copied offsite

## Reporting

Found something in this repository that should not be public? See [SECURITY.md](../SECURITY.md).
