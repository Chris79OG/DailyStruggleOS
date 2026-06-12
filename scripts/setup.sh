#!/usr/bin/env bash
set -euo pipefail

dry_run=0

case "${1:-}" in
  "" )
    ;;
  "--dry-run"|"-n" )
    dry_run=1
    ;;
  * )
    echo "Usage: bash scripts/setup.sh [--dry-run]"
    exit 2
    ;;
esac

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd -- "$script_dir/.." && pwd)"

directories=(
  "inbox/raw"
  "inbox/processed"
  "ideas/raw"
  "ideas/reviewed"
  "ideas/someday"
  "projects"
  "work"
  "life"
  "finance"
  "documents"
  "decisions"
  "reviews"
  "archive"
  "exports"
  ".dailystruggleos/local"
)

for directory in "${directories[@]}"; do
  if [[ "$dry_run" -eq 1 ]]; then
    echo "Would ensure directory: $directory"
  else
    mkdir -p "$root/$directory"
    echo "Ensured directory: $directory"
  fi
done

state_local="$root/.dailystruggleos/STATE.local.md"

if [[ -f "$state_local" ]]; then
  echo "STATE.local.md already exists; leaving it unchanged."
elif [[ "$dry_run" -eq 1 ]]; then
  echo "Would create private local state: .dailystruggleos/STATE.local.md"
else
  cat > "$state_local" <<'EOF'
# DailyStruggleOS Local State

This file is private and ignored by Git.

## Profile

- name:
- preferred_language:
- timezone:

## Current Focus

- top_priority:
- next_step:

## Open Loops

- [ ] 
- [ ] 
- [ ] 

## Ideas

- raw_capture_folder: ideas/raw
- next_idea_review:

## Last Updated

- date:
- updated_by:
EOF
  echo "Created private local state: .dailystruggleos/STATE.local.md"
fi

echo "DailyStruggleOS setup complete."
