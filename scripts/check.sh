#!/usr/bin/env bash
# Trivial check. Fails only on a merge_group run when the tree contains
# fail-in-queue.txt, so a PR can be green on pull_request and red in the queue.
set -euo pipefail
echo "event=${GITHUB_EVENT_NAME:-local} ref=${GITHUB_REF:-none} sha=${GITHUB_SHA:-none}"
ls -1
if [ "${GITHUB_EVENT_NAME:-}" = "merge_group" ] && [ -f fail-in-queue.txt ]; then
  echo "fail-in-queue.txt present on a merge_group run: failing on purpose"
  exit 1
fi
echo ok
