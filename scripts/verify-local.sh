#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md docs/explanation.md .github/workflows/validate.yml scripts/01-workspace.sh scripts/02-ownership-and-evidence.sh evidence/README.md screenshots/README.md reference/'Linux Task 01.pdf'; do
  [[ -f "$repo/$f" ]] || { echo "Missing repository file: $f" >&2; exit 1; }
done
if [[ "${1:-}" == '--static' ]]; then
  echo 'Static files present; practical not executed on this runner.'
  exit 0
fi
[[ "$(id -un)" == 'agent007' ]] || { echo 'Run local verification as agent007.' >&2; exit 1; }
base='/home/agent007/mission'
for f in intel/targets.txt intel/routes.txt intel/listing1.txt intel/listing2.txt intel/listing3.txt ops/backup/routes.txt; do
  [[ -f "$base/$f" ]] || { echo "Missing workspace file: $f" >&2; exit 1; }
done
[[ ! -e "$base/intel/keys.txt" ]] || { echo 'keys.txt should have been removed.' >&2; exit 1; }
[[ "$(stat -c '%a' "$base/intel/targets.txt")" == '640' ]] || { echo 'targets.txt mode is not 640.' >&2; exit 1; }
[[ "$(stat -c '%U' "$base/intel/targets.txt")" == 'root' ]] || { echo 'targets.txt is not root-owned.' >&2; exit 1; }
[[ -s "$repo/evidence/final_ls_laR.txt" ]] || { echo 'Missing final listing evidence.' >&2; exit 1; }
echo 'Local assignment file checks passed.'
