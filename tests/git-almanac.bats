#!/usr/bin/env bats
# Smoke test for the shell entry point: it must find Bun without relying on PATH.

bats_require_minimum_version 1.5.0

setup() {
  ENTRY="$BATS_TEST_DIRNAME/../bin/git-almanac"
}

@test "--version runs from a bare PATH" {
  if ! command -v bun >/dev/null 2>&1 &&
    [ ! -x "${HOME:-/nonexistent}/.bun/bin/bun" ] &&
    [ ! -x /opt/homebrew/bin/bun ] && [ ! -x /usr/local/bin/bun ]; then
    skip "bun is not in a location the entry point searches"
  fi
  run env PATH=/usr/bin:/bin "$ENTRY" --version
  [ "$status" -eq 0 ]
  [[ "$output" =~ [0-9]+\.[0-9]+\.[0-9]+ ]] || false
}
