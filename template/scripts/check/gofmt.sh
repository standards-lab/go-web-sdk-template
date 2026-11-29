#!/usr/bin/env bash
# The check's format step: fails, listing the files, when gofmt would change any file in a module
# of $GO_MODULES; writes nothing.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -eu
export GOWORK=off
for mod in $GO_MODULES; do
  cd "$MISE_PROJECT_ROOT/$mod"
  unformatted=$(gofmt -l .)
  if [ -n "$unformatted" ]; then echo "gofmt: unformatted files:"; echo "$unformatted"; exit 1; fi
done
