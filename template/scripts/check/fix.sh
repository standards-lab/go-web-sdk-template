#!/usr/bin/env bash
# The check's fix step: go fix -diff in each module of $GO_MODULES, the integration suite included; writes nothing.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  go fix -tags integration -diff ./...
done
