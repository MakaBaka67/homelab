# Services

| ID | Service | Type | VLAN | Status | Notes |
|---:|---|---|:-:|---|---|
| 100 | Home Assistant | VM | 40 | ✅ | Needs reach into IoT; the only VM |
| 101 | CasaOS | LXC | 50 | 🗄️ Legacy | Old all-in-one setup; data being migrated to dedicated containers |
| 105 | Finanzas | LXC | 50 | ✅ | Personal finance web app |
| 110 | Proxmox Backup Server | LXC | 50 | ✅ | Target for all guest backups, datastore on the external SSD |
| 111 | AdGuard Home | LXC | 10 | ✅ | DNS for the whole network |
| 112 | Syncthing | LXC | 50 | ✅ | Peer-to-peer file sync |
| 114 | Immich | LXC | 50 | ✅ | Photo backup from phones |
| 115 | Nextcloud | LXC | 50 | ✅ | Files, calendar and contacts |
| 116 | Paperless-ngx | LXC | 50 | 🛠️ | OCR for scanned paperwork |
| 117 | Vaultwarden | LXC | 50 | 🛠️ | Bitwarden-compatible password manager |
| 118 | Actual Budget | LXC | 50 | 🛠️ | Envelope budgeting |
| 119 | n8n | LXC | 50 | 🛠️ | Automations (Telegram, mail, calendar) |
| 120 | Grafana | LXC | 50 | ✅ | Dashboards |

*VLAN column = intended placement according to [network.md](network.md).*

## Why each one

- **Home Assistant** — one place for every smart device, regardless of brand.
- **AdGuard Home** — fewer ads and trackers on every device, and DNS logs that help spot strange traffic.
- **Immich + Nextcloud + Syncthing** — replace Google Photos and iCloud; the data stays at home.
- **Proxmox Backup Server** — incremental, deduplicated backups; restoring a container takes minutes.
- **Vaultwarden** — self-hosted password manager; only reachable through Tailscale.
- **Paperless-ngx** — scan a letter, find it later by its text.
- **n8n** — glue between services (alerts, reminders, small bots).
- **Grafana** — see what the node is doing before something breaks.

## Access

No service is exposed to the Internet. Everything is reached from the LAN or through Tailscale ([remote-access.md](remote-access.md)).
