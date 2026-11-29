#!/usr/bin/env bash
# The check's lint step: golangci-lint in each module of $GO_MODULES, the integration suite included.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  golangci-lint run --build-tags integration ./...
done
