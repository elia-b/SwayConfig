#!/usr/bin/env bash

if [[ -z ${1:-} ]]; then
    printf '%s\n' \
        '#4878D0  Blue' \
        '#EE854A  Orange' \
        '#6ACC64  Green' \
        '#D65F5F  Red' \
        '#956CB4  Purple' \
        '#8C613C  Brown' \
        '#DC7EC0  Pink' \
        '#797979  Grey' \
        '#E6C229  Yellow' \
        '#82C6E2  Light blue'
else
    hex=${1%% *}
    printf '%s' "$hex" | wl-copy
fi
