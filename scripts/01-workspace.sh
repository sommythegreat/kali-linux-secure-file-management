#!/usr/bin/env bash
set -euo pipefail
if [[ "$(id -un)" != 'agent007' ]]; then
  echo 'ERROR: this script must be run by agent007 (not root).' >&2
  exit 1
fi
mission='/home/agent007/mission'
if [[ -e "$mission" ]]; then
  echo "ERROR: $mission already exists; inspect it before retrying." >&2
  exit 1
fi
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$repo/evidence"
mkdir "$mission"
cd "$mission"
mkdir intel ops
cd ops
mkdir backup
cd ../intel
touch targets.txt routes.txt keys.txt
# Three separate requested listings, saved in intel/.
ls > listing1.txt
ls -l > listing2.txt
ls -la > listing3.txt
{
  echo 'Step 5: copy routes.txt to backup and delete keys.txt'
  cp routes.txt ../ops/backup/routes.txt
  rm keys.txt
  echo 'Step 6: set targets.txt mode 640'
  chmod 640 targets.txt
  ls -l targets.txt
  echo 'Step 7: remove backup/routes.txt and restore from intel/routes.txt'
  rm ../ops/backup/routes.txt
  cp routes.txt ../ops/backup/routes.txt
  echo 'Restored backup:'
  ls -l ../ops/backup/routes.txt
} | tee "$repo/evidence/operations_log.txt"
ls -l targets.txt > "$repo/evidence/permissions_before_ownership.txt"
ls -laR "$mission" > "$repo/evidence/workspace_tree.txt"
{
  echo 'Commands performed by scripts/01-workspace.sh (see source for exact order):'
  echo 'mkdir mission; cd mission; mkdir intel ops; cd ops; mkdir backup; cd ../intel'
  echo 'touch targets.txt routes.txt keys.txt'
  echo 'ls > listing1.txt; ls -l > listing2.txt; ls -la > listing3.txt'
  echo 'cp routes.txt ../ops/backup/routes.txt; rm keys.txt'
  echo 'chmod 640 targets.txt; ls -l targets.txt'
  echo 'rm ../ops/backup/routes.txt; cp routes.txt ../ops/backup/routes.txt'
  echo 'ls -laR /home/agent007/mission'
} > "$repo/evidence/commands_used.txt"
echo 'Finished steps 3-7. Next: bash scripts/02-ownership-and-evidence.sh'
