#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
required_variables=(-var resource_group_name=rg-validate -var image_name=img-validate)
valid_subscription_id=00000000-0000-0000-0000-000000000000

packer validate -var "subscription_id=$valid_subscription_id" "${required_variables[@]}" .
echo 'ok   accepts a lowercase GUID as subscription_id'

invalid_run=(packer validate -var subscription_id=NOT-A-GUID "${required_variables[@]}" .)
if output="$("${invalid_run[@]}" 2>&1)"; then
    echo 'FAIL rejects an invalid subscription_id: packer validate succeeded' >&2
    exit 1
fi
if [[ $output != *'must be a lowercase GUID'* ]]; then
    printf 'FAIL rejects an invalid subscription_id: unexpected error\n%s\n' "$output" >&2
    exit 1
fi
echo 'ok   rejects an invalid subscription_id'
