#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
source_path=${1:-"$root"}
export DISABLE_TELEMETRY=1
temp=$(mktemp -d)
trap 'python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$temp"' EXIT
cd "$temp"
npx --yes skills@1.10.1 add "$source_path" --list
for folder in "$root"/skills/*; do
  name=$(basename "$folder")
  mkdir "$temp/$name"
  cd "$temp/$name"
  npx --yes skills@1.10.1 add "$source_path" --skill "$name" --agent codex -y
  test "$(find .agents/skills -name SKILL.md | wc -l | tr -d ' ')" = 1
  diff -r -x __pycache__ -x .DS_Store "$folder" ".agents/skills/$name"
  echo "Verified isolated install of $name"
done
