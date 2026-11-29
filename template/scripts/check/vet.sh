#!/usr/bin/env bash
# The check's vet step: go vet in each module of $GO_MODULES, the integration suite included.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  go vet -tags integration ./...
done
