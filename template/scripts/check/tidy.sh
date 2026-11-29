#!/usr/bin/env bash
# The check's tidy step: go mod tidy -diff in each module of $GO_MODULES; writes nothing.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  go mod tidy -diff
done
