#!/usr/bin/env bash
# lxc-update-all.sh — update packages inside every running LXC container.
# Run on the Proxmox host as root, ideally right after a backup.
#
#   ./lxc-update-all.sh              # update all running containers
#   ./lxc-update-all.sh --dry-run    # only show what would be done
#   SKIP="101 116" ./lxc-update-all.sh   # skip some container IDs
#
# Supports Debian/Ubuntu (apt) and Alpine (apk) containers.
# Docker images inside the containers are NOT updated by this script.
set -uo pipefail

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true
SKIP="${SKIP:-}"

command -v pct >/dev/null || { echo "pct not found: run this on a Proxmox host" >&2; exit 1; }
[[ $EUID -eq 0 ]] || { echo "Run as root" >&2; exit 1; }

ok=(); failed=(); skipped=()

for id in $(pct list | awk 'NR>1 && $2=="running" {print $1}'); do
  name=$(pct config "$id" | awk -F': ' '/^hostname:/ {print $2}')
  if [[ " $SKIP " == *" $id "* ]]; then
    skipped+=("$id ($name)"); continue
  fi

  os=$(pct exec "$id" -- sh -c '. /etc/os-release 2>/dev/null; echo "${ID:-unknown}"')
  case "$os" in
    debian|ubuntu) cmd='export DEBIAN_FRONTEND=noninteractive; apt-get update -qq && apt-get -y -qq dist-upgrade && apt-get -y -qq autoremove' ;;
    alpine)        cmd='apk update -q && apk upgrade -q' ;;
    *)             skipped+=("$id ($name, $os)"); continue ;;
  esac

  echo "==> $id $name ($os)"
  if $DRY_RUN; then
    echo "    would run: $cmd"; ok+=("$id ($name)"); continue
  fi
  if pct exec "$id" -- sh -c "$cmd"; then
    ok+=("$id ($name)")
  else
    failed+=("$id ($name)")
  fi
done

echo
echo "Updated: ${#ok[@]}  Failed: ${#failed[@]}  Skipped: ${#skipped[@]}"
((${#failed[@]}))  && printf '  FAILED  %s\n' "${failed[@]}"
((${#skipped[@]})) && printf '  skipped %s\n' "${skipped[@]}"
((${#failed[@]} == 0))
