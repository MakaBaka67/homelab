# Backups

## Current setup

| What | How | Where |
|---|---|---|
| All containers and the VM | Scheduled backup job to **Proxmox Backup Server** (CT 110) | `pbs-datos` on the external SSD |
| Fallback archives | `vzdump` | `backups-ext` on the external SSD |
| Phone photos | Immich | Inside the Immich container (covered by the job above) |

PBS stores backups **incrementally and deduplicated**, so each run only writes what changed.

### Retention

*To document:* the prune settings of the PBS datastore (how many daily, weekly and monthly backups are kept).

## Checks

- [ ] [`scripts/check-backups.sh`](../scripts/check-backups.sh) scheduled every morning with cron: Telegram alert if the last backup job failed or is older than 26 hours.
- [ ] PBS **verify jobs** to re-read the chunks weekly and detect silent corruption.
- [ ] **Restore test** once a month: restore a random container to a new ID, boot it, check the service, destroy it.

## 3-2-1 status

| Rule | Status |
|---|---|
| **3** copies of the data | ⚠️ Production + PBS |
| **2** different media | ✅ Internal SSD + external SSD |
| **1** copy offsite | ❌ Planned (see issues) |

The weak point is clear: the node and the backup disk are in the same room. An offsite PBS sync or an encrypted cloud copy is on the roadmap.
