# Proxmox VE

Single node running **Proxmox VE 9.x**. No cluster, no HA: simplicity first.

## Storage

| Storage | Type | Used for |
|---|---|---|
| `local` | Directory on the system SSD | ISO images and container templates |
| `local-lvm` | LVM-thin on the system SSD | Disks of every container and VM |
| `backups-ext` | Directory on the external SSD | `vzdump` archives (local fallback) |
| `pbs-datos` | Proxmox Backup Server | Deduplicated, incremental backups |

## Guest conventions

### IDs

| Range | Use |
|---|---|
| `100–109` | Core / legacy (Home Assistant VM, CasaOS, finance app) |
| `110–119` | Infrastructure and personal services |
| `120–129` | Observability |
| `130+` | Free for new services |

### Tags

Tags make the tree readable and let scripts filter guests.

| Tag | Meaning |
|---|---|
| `servicio` | Long-running service |
| `docker` | The container runs Docker inside |
| `migrado` | Migrated from the old CasaOS setup |
| `nuevo` | Recently deployed, still being configured |
| `legacy` | To be retired |
| `backup`, `infra`, `dns`, `monitorizacion`, ... | Functional area |

## LXC vs VM

- **LXC by default.** Containers share the host kernel, so they use a fraction of the RAM of a VM. With 16 GB this decides everything.
- **VM only when needed.** Home Assistant OS ships as a full appliance and wants its own kernel, so it is the only VM.
- **Unprivileged containers (goal).** Containers should be unprivileged unless a service really needs otherwise: root inside the container is mapped to an unprivileged user on the host. Reviewing the containers migrated from CasaOS is on the checklist.

## Updates

- Host: `apt update && apt full-upgrade` after reading the Proxmox release notes.
- Containers: [`scripts/lxc-update-all.sh`](../scripts/lxc-update-all.sh), ideally right after a backup.
