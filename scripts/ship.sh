#!/usr/bin/env bash
# ship.sh "commit message"
# main in ops-demo only accepts pull requests. During a demo, this commits your
# local changes on a new branch, opens a pull request and merges it with your
# repository-admin bypass. Run it inside your local clone of ops-demo.
set -euo pipefail
MSG="${1:-Demo change}"
if [ -z "$(git status --porcelain)" ]; then echo "Nothing to commit: main is already up to date."; exit 0; fi
BR="demo-$(date +%Y%m%d%H%M%S)"
git switch -q -c "$BR"
git add -A
git commit -qm "$MSG"
git push -q -u origin "$BR"
gh pr create --fill --title "$MSG" >/dev/null
gh pr merge --squash --admin --delete-branch
git switch -q main
git pull -q
echo "Merged: $MSG"
