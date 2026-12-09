#!/usr/bin/env bats

setup() {
    bats_load_library bats-support
    bats_load_library bats-assert
}

# The standard's own reusable workflow is addressed by the moving
# `standard-current` ref, which the standard keeps in sync; every other
# reference must be a full 40-character commit SHA.
@test "ci.yml pins every uses reference to a full 40-character commit SHA" {
    run grep -E '^\s*(-\s*)?["'"'"']?uses["'"'"']?:' .github/workflows/ci.yml
    assert_success
    run grep -vE "^\s*(-\s*)?[\"']?uses[\"']?:\s*([\"'][^[:space:]#\"']+@[0-9a-f]{40}[\"'](\s+#.*)?\s*|[^[:space:]#\"']+@[0-9a-f]{40}(\s+#.*)?\s*)$" <<<"$output"
    unpinned=$output
    run grep -vE '^\s*$|^\s*(-\s*)?uses:\s*pr0d1r2/set-and-setting/\.github/workflows/[A-Za-z0-9_.-]+\.yml@standard-current\s*$' <<<"$unpinned"
    assert_failure 1
}
