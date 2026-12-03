#!/usr/bin/env bash
# reset-demo.sh ORG
# Puts ops-demo back to its starting state before a session (20-30 minutes before
# you need it). Safe to run more than once. It does NOT touch the seeded issues,
# so the "no update for 5 days" items stay stale.
set -euo pipefail
ORG="${1:-}"
if [ -z "$ORG" ]; then echo "Usage: scripts/reset-demo.sh ORG" >&2; exit 1; fi
REPO="$ORG/ops-demo"

echo "== Restoring files changed by demos (demos 5, 7, 8)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
gh repo clone "$REPO" "$TMP/r" -- -q
cd "$TMP/r"
git switch -q -c "reset-$(date +%Y%m%d%H%M%S)"
for p in docs/request-process.md .github/workflows .github/agents; do
  git rm -r -q --ignore-unmatch "$p"
  git checkout demo-baseline -- "$p"
done
git rm -r -q --ignore-unmatch status
gh aw compile >/dev/null
git add -A
if git diff --cached --quiet; then
  echo "   files already at baseline"
else
  git commit -qm "Reset demo files to baseline"
  git push -q -u origin HEAD
  gh pr create -R "$REPO" --fill --title "Reset demo files to baseline" >/dev/null
  gh pr merge -R "$REPO" --squash --admin --delete-branch
  echo "   restored and merged"
fi
cd - >/dev/null

echo "== Deleting the 'Demo board' project (demo 2)"
for n in $(gh project list --owner "$ORG" --format json --jq '.projects[] | select(.title=="Demo board") | .number'); do
  gh project delete "$n" --owner "$ORG" >/dev/null && echo "   deleted project $n"
done

echo "== Closing draft status issues and removing 'approved' (demo 11)"
for n in $(gh issue list -R "$REPO" --state open --label draft --json number --jq '.[].number'); do
  gh issue edit "$n" -R "$REPO" --remove-label approved >/dev/null 2>&1 || true
  gh issue close "$n" -R "$REPO" --reason "not planned" >/dev/null && echo "   closed #$n"
done

echo "== Closing issues created live in demos (label demo; demos 1 and 4)"
for n in $(gh issue list -R "$REPO" --state open --label demo --json number --jq '.[].number'); do
  gh issue close "$n" -R "$REPO" --reason "not planned" >/dev/null && echo "   closed #$n"
done

echo "== Removing the summarise and severity labels (demo 9)"
for n in $(gh issue list -R "$REPO" --state open --label summarise --json number --jq '.[].number'); do
  gh issue edit "$n" -R "$REPO" --remove-label summarise,sev-1,sev-2,sev-3,needs-engineer-review >/dev/null 2>&1 || true
  echo "   reset labels on #$n"
done

echo "== Closing pull requests opened by agents in demos (demo 7)"
for n in $(gh pr list -R "$REPO" --state open --json number,headRefName --jq '.[] | select(.headRefName | startswith("copilot/")) | .number'); do
  gh pr close "$n" -R "$REPO" --delete-branch >/dev/null && echo "   closed pull request #$n"
done

echo "== Cancelling runs still in progress (demo 12)"
for id in $(gh run list -R "$REPO" --status in_progress --json databaseId --jq '.[].databaseId'); do
  gh run cancel "$id" -R "$REPO" >/dev/null && echo "   cancelled run $id"
done
for id in $(gh run list -R "$REPO" --status waiting --json databaseId --jq '.[].databaseId'); do
  gh run cancel "$id" -R "$REPO" >/dev/null && echo "   cancelled waiting run $id"
done

echo "== Re-enabling disabled workflows (demo 12)"
gh workflow list -R "$REPO" --all --json name,state,path \
  --jq '.[] | select(.state != "active") | .path' | while read -r wf; do
  gh workflow enable "$(basename "$wf")" -R "$REPO" && echo "   enabled $(basename "$wf")"
done

echo
echo "Done. Before the session, check engine authentication with one run:"
echo "  gh workflow run weekly-status.lock.yml -R $REPO"
