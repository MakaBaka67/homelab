#!/usr/bin/env bash
# check-backups.sh — alert to Telegram if the last backup job failed or is too old.
# Read-only. Run on the Proxmox host, e.g. every morning from cron:
#
#   30 8 * * * /root/homelab/scripts/check-backups.sh
#
# Config: /etc/homelab/telegram.env (see configs/telegram.env.example)
#   TELEGRAM_BOT_TOKEN=...
#   TELEGRAM_CHAT_ID=...
#   MAX_AGE_HOURS=26        # optional
#
# Requires: pvesh (Proxmox), jq, curl
set -euo pipefail

CONFIG="${CONFIG:-/etc/homelab/telegram.env}"
# shellcheck source=/dev/null
[[ -f "$CONFIG" ]] && source "$CONFIG"
MAX_AGE_HOURS="${MAX_AGE_HOURS:-26}"
NODE="$(hostname)"

notify() {
  echo "$1"
  if [[ -n "${TELEGRAM_BOT_TOKEN:-}" && -n "${TELEGRAM_CHAT_ID:-}" ]]; then
    curl -fsS --max-time 10 \
      --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" \
      --data-urlencode "text=$1" \
      "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" >/dev/null || true
  fi
}

last=$(pvesh get "/nodes/${NODE}/tasks" --typefilter vzdump --limit 1 --output-format json | jq -c '.[0] // empty')

if [[ -z "$last" ]]; then
  notify "⚠️ [${NODE}] No backup jobs found in the task log."
  exit 1
fi

status=$(jq -r '.status // "running"' <<<"$last")
end=$(jq -r '.endtime // 0' <<<"$last")
age_h=$(( ( $(date +%s) - end ) / 3600 ))

if [[ "$status" != "OK" ]]; then
  notify "❌ [${NODE}] Last backup job ended with status: ${status}"
  exit 1
fi
if (( age_h > MAX_AGE_HOURS )); then
  notify "⚠️ [${NODE}] Last successful backup is ${age_h} h old (limit ${MAX_AGE_HOURS} h)."
  exit 1
fi

echo "✅ [${NODE}] Last backup OK, ${age_h} h ago."
