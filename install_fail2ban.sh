#!/usr/bin/env bash
set -euo pipefail
JAIL_PATH="${JAIL_PATH:-./jail.local}"
DRY_RUN="${DRY_RUN:-true}"
run(){ if [[ "$DRY_RUN" == "true" ]]; then echo "DRY RUN: $*"; else eval "$@"; fi }
if command -v apt-get >/dev/null; then run 'sudo apt-get update && sudo apt-get -y install fail2ban';
elif command -v yum >/dev/null; then run 'sudo yum -y install epel-release fail2ban || sudo yum -y install fail2ban';
else echo 'Unsupported OS'; exit 1; fi
run "sudo cp '$JAIL_PATH' /etc/fail2ban/jail.local"
run 'sudo systemctl enable --now fail2ban'
echo 'Fail2Ban setup complete.'
