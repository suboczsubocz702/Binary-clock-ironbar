#!/usr/bin/env bash

ON="●"
OFF="○"

to_bin() {
    local n=$1
    local out=""
    for ((i=3; i>=0; i--)); do
        if (( (n >> i) & 1 )); then
            out+=$ON
        else
            out+=$OFF
        fi
    done
    printf "%s" "$out"
}

h=$(date +%H)
m=$(date +%M)

printf "%s %s  %s %s\n" \
    "$(to_bin "${h:0:1}")" \
    "$(to_bin "${h:1:1}")" \
    "$(to_bin "${m:0:1}")" \
    "$(to_bin "${m:1:1}")"

