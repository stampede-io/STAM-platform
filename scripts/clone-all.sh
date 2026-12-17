#!/bin/bash
# Clone every STAMPEDE repo side by side in the current directory.
# Optional $1: branch to check out in each repo (e2e.yml passes the branch
# under test). Repos without that branch (e.g. STAM-gitops has no Dev) fall
# back to their default branch. No argument = default branches, as before.
set -e
ORG="stampede-io"
BRANCH="${1:-}"
REPOS=(STAM-gateway STAM-identity STAM-catalog STAM-booking STAM-payment STAM-notification STAM-frontend STAM-platform STAM-gitops)
for repo in "${REPOS[@]}"; do
  url="https://github.com/$ORG/$repo.git"
  if [ -d "$repo" ]; then
    echo "$repo already exists, skipping"
  elif [ -n "$BRANCH" ] && git ls-remote --exit-code "$url" "refs/heads/$BRANCH" >/dev/null; then
    git clone --branch "$BRANCH" "$url"
  else
    [ -n "$BRANCH" ] && echo "$repo has no $BRANCH branch, using its default"
    git clone "$url"
  fi
done
echo "All repos cloned. Run: cd STAM-platform/compose-dev && docker compose up"
