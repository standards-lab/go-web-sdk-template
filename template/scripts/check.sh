#!/usr/bin/env bash
# The one read-only check, as CI runs it. For each module of $GO_MODULES it runs the Go steps under
# scripts/check/ in order (build, vet, gofmt, fix, tidy, test, lint), stopping at the first that
# fails, then runs scripts/check/context.sh, the context lints. Each step is runnable alone, and
# the agent profile wraps test, vet, and lint as tasks. Run it through `mise run check`.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
steps=$(dirname "$0")/check
for mod in $GO_MODULES; do
  echo "check: $mod"
  for step in build vet gofmt fix tidy test lint; do
    GO_MODULES=$mod bash "$steps/$step.sh"
  done
done
bash "$steps/context.sh"
