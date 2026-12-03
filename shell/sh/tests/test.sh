#!/usr/bin/env bash
set -euo pipefail

template_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
runner=("${POSIX_SHELL:-sh}" "$template_root/example-template.sh")
failures=0

matches() {
    local actual="$1" expected="$2"
    if [[ -z $expected ]]; then
        [[ -z $actual ]]
    else
        [[ $actual == *"$expected"* ]]
    fi
}

expect() {
    local description="$1" expected_status="$2" expected_stdout="$3" expected_stderr="$4"
    shift 4
    local stdout stderr_file stderr status=0
    stderr_file="$(mktemp)"
    stdout="$("${runner[@]}" "$@" 2>"$stderr_file")" || status=$?
    stderr="$(<"$stderr_file")"
    rm -f -- "$stderr_file"
    if [[ $status -eq $expected_status ]] &&
        matches "$stdout" "$expected_stdout" &&
        matches "$stderr" "$expected_stderr"; then
        printf 'ok   %s: %s\n' "${runner[0]}" "$description"
    else
        printf 'FAIL %s: %s\n' "${runner[0]}" "$description"
        printf '  status: %s (expected %s)\n' "$status" "$expected_status"
        printf '  stdout: %q\n  stderr: %q\n' "$stdout" "$stderr"
        failures=$((failures + 1))
    fi
}

expect 'greets a name' 0 'Hello, Ada Lovelace.' '' 'Ada Lovelace'
expect '-h prints usage' 0 'Usage: ' '' -h
expect 'missing NAME is a usage error' 2 '' 'Usage: '
expect 'extra arguments are a usage error' 2 '' 'Usage: ' a b
expect 'blank NAME is rejected' 2 '' 'NAME must not be empty' '   '
expect 'unknown option is rejected' 2 '' 'unknown option: -x' -x

exit $((failures > 0))
