#!/usr/bin/env bash
set -euo pipefail

readonly script_name="${0##*/}"

usage() {
    cat <<USAGE
Usage: $script_name [-h] NAME

Print a greeting for NAME.

Options:
  -h  Show this help and exit.
USAGE
}

die() {
    printf '%s: %s\n' "$script_name" "$1" >&2
    exit "${2:-1}"
}

main() {
    local option
    while getopts ':h' option; do
        case "$option" in
            h)
                usage
                exit 0
                ;;
            *) die "unknown option: -$OPTARG" 2 ;;
        esac
    done
    shift $((OPTIND - 1))
    if [[ $# -ne 1 ]]; then
        usage >&2
        exit 2
    fi
    [[ $1 == *[![:space:]]* ]] || die "NAME must not be empty" 2
    printf 'Hello, %s.\n' "$1"
}

main "$@"
