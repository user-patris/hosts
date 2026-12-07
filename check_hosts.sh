#!/bin/bash

verifica_ip() {
    local ip="$1"
    IFS='.' read -r a b c d <<< "$ip"

    for x in "$a" "$b" "$c" "$d"; do
        [[ "$x" =~ ^[0-9]+$ ]] || return 1
        [ "$x" -ge 0 ] && [ "$x" -le 255 ] || return 1
    done

    return 0
}

while read -r ip rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    if verifica_ip "$ip"; then
        echo "OK: $ip ($rest)"
    else
        echo "INVALID: $ip ($rest)"
    fi
done < /etc/hosts
