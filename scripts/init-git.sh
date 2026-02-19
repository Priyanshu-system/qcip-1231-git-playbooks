#!/usr/bin/env bash
set -euo pipefail

if [ ! -d .git ]; then
  git init
fi

git add .
git commit -m "feat: bootstrap QCIP-1231 git-based playbooks and roles"

echo "Set your remote and push:"
echo "  git remote add origin <git-repo-url>"
echo "  git branch -M main"
echo "  git push -u origin main"
