#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "git-dummy-commit: provide git identity, skip wildcard xo lint, run ava tests"
git config --global user.email "policyguard-ci@example.com"
git config --global user.name "PolicyGuard CI"
npm install --no-audit --no-fund
npm install --no-save --no-audit --no-fund ava@0.25.0
npx ava
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
