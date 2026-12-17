#!/usr/bin/env bash
set -euo pipefail
if [[ "$(id -un)" != 'agent007' ]]; then
  echo 'ERROR: this script must be launched as agent007.' >&2
  exit 1
fi
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mission='/home/agent007/mission'
target="$mission/intel/targets.txt"
[[ -f "$target" && -f "$mission/ops/backup/routes.txt" ]] || {
  echo 'ERROR: workspace is incomplete; run step 01 first.' >&2
  exit 1
}
# Required temporary privilege only for changing the ownership to root.
sudo chown root:root "$target"
ls -l "$target" > "$repo/evidence/ownership_after.txt"
ls -laR "$mission" > "$repo/evidence/final_ls_laR.txt"
{
  id agent007
  getent passwd agent007
} > "$repo/evidence/account_check.txt"
{
  echo 'sudo chown root:root /home/agent007/mission/intel/targets.txt'
  echo 'ls -l /home/agent007/mission/intel/targets.txt'
  echo 'ls -laR /home/agent007/mission'
  echo 'id agent007; getent passwd agent007'
} >> "$repo/evidence/commands_used.txt"
bash "$repo/scripts/verify-local.sh"
echo 'Finished step 8 and captured real final evidence.'
