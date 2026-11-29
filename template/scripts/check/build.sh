#!/usr/bin/env bash
# The check's build step: go build in each module of $GO_MODULES.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  go build ./...
done
