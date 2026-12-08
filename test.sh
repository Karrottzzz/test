#!/usr/bin/env bash

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Folderul curent nu este un repository Git."
  exit 1
fi

branch=$(git branch --show-current)
changes=$(git status --porcelain | wc -l)

echo "Branch activ: ${branch:-detached}"
echo "Fișiere modificate/netrăcuite: $changes"
echo "--- Ultimele commit-uri ---"
git log -n 3 --oneline
