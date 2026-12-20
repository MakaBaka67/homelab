# Monitoring

## What is watched

| Signal | Tool | Alert |
|---|---|---|
| Websites and services up/down | Uptime checks | Telegram message on failure and on recovery |
| Backup job result and age | [`check-backups.sh`](../scripts/check-backups.sh) *(new)* | Telegram message |
| Node and container resources | Grafana (CT 120) | Dashboards *(planned, see below)* |

## Telegram alerts

All alerts go to a private Telegram bot. The bot token and chat ID live in a file on the host that is **not** in this repository; see [`configs/telegram.env.example`](../configs/telegram.env.example).

## Grafana

Grafana runs in CT 120. The plan is to feed it with Proxmox's built-in metric server (InfluxDB or Graphite target) so node and guest metrics appear without installing agents in every container.

### Planned dashboards

- Node overview: CPU, RAM, load, disk usage per storage, temperatures
- Containers: top consumers of CPU and RAM
- Backups: duration and size of each job over time
