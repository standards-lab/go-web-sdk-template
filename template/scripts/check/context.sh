#!/usr/bin/env bash
# The check's context step: lint-context and lint-references at the project root and, when the
# project is nested in a git repository, at its top level. Both lints always run, and the step
# fails if either fails anywhere.
# See architecture/standards/go-elemental/principles/release-and-ci.md
set -u
cd "$MISE_PROJECT_ROOT"
root=$(pwd -P)
top=$(git rev-parse --show-toplevel 2>/dev/null || echo "$root")
fail=0
for lint in lint-context lint-references; do
  if ! command -v "$lint" >/dev/null; then
    echo "FAIL: $lint is not on PATH; run mise install" >&2
    fail=1
    continue
  fi
  "$lint" || fail=1
  [ "$top" = "$root" ] || (cd "$top" && "$lint") || fail=1
done
exit "$fail"
