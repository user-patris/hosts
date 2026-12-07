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

verifica_dns() {
    local host="$1"
    local ip="$2"
    local dns="$3"

    if ! verifica_ip "$ip"; then
        echo "IP invalid: $ip"
        return 1
    fi

    if nslookup "$host" "$dns" 2>/dev/null | grep -q "Address: $ip"; then
        echo "OK DNS: $host are IP-ul $ip pe serverul $dns"
        return 0
    else
        echo "EROARE DNS: $host nu corespunde cu $ip pe serverul $dns"
        return 1
    fi
}

DNS_SERVER="${1:-8.8.8.8}"

while read -r ip host rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue
    verifica_dns "$host" "$ip" "$DNS_SERVER"
done < /etc/hosts
echo "Modificat de Hirceanu Patricia"
