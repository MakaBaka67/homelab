#!/usr/bin/env bash
# pve-inventory.sh — Markdown table of every guest on the Proxmox node.
# Read-only. Run on the Proxmox host as root (or a user with PVEAuditor).
#
#   ./pve-inventory.sh            # print to stdout
#   ./pve-inventory.sh > inventory.md
#
# Requires: pvesh (Proxmox), jq
set -euo pipefail

command -v pvesh >/dev/null || { echo "pvesh not found: run this on a Proxmox host" >&2; exit 1; }
command -v jq    >/dev/null || { echo "jq not found: apt install jq" >&2; exit 1; }

human() { # bytes -> human readable
  numfmt --to=iec --suffix=B "${1:-0}" 2>/dev/null || echo "$1"
}

echo "| ID | Name | Type | Status | RAM | Disk | Tags |"
echo "|---:|---|---|---|---:|---:|---|"

pvesh get /cluster/resources --type vm --output-format json |
  jq -r 'sort_by(.vmid)[] | [.vmid, .name, .type, .status, (.maxmem // 0), (.maxdisk // 0), (.tags // "")] | @tsv' |
  while IFS=$'\t' read -r id name type status mem disk tags; do
    [[ "$type" == "qemu" ]] && type="VM" || type="LXC"
    tags="${tags//;/, }"
    printf '| %s | %s | %s | %s | %s | %s | %s |\n' \
      "$id" "$name" "$type" "$status" "$(human "$mem")" "$(human "$disk")" "$tags"
  done
