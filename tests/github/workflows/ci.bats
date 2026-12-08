#!/usr/bin/env bats

setup() {
    bats_load_library bats-support
    bats_load_library bats-assert
}

@test "ci.yml pins every uses reference to a full 40-character commit SHA" {
    run grep -E '^\s*(-\s*)?["'"'"']?uses["'"'"']?:' .github/workflows/ci.yml
    assert_success
    run grep -vE "^\s*(-\s*)?[\"']?uses[\"']?:\s*([\"'][^[:space:]#\"']+@[0-9a-f]{40}[\"'](\s+#.*)?\s*|[^[:space:]#\"']+@[0-9a-f]{40}(\s+#.*)?\s*)$" <<<"$output"
    assert_failure
}
