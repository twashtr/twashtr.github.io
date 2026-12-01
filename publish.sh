#!/usr/bin/env bash
# Publish the garden: commit every change in content/ and push.
# GitHub Actions rebuilds the site in ~45s.
set -e
cd "$(dirname "$0")"
git add -A
git commit -m "notes: $(date +%Y-%m-%d)" || echo "nothing new to commit"
git push
echo "→ https://twashtr.github.io (live in ~45s)"
