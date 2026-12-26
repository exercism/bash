#!/usr/bin/env bash

label() {
    local path=$1
    echo "$(basename "$(dirname "$path")"): $(basename "$path")"
}

check() {
    local output status
    output=$("$@" 2>&1)
    status=$?

    if (( status == 0 )); then
        echo "OK: $output"
    else
        echo "FAILED ($status): $output"
    fi
}

problems() {
    local errors
    errors=$("$@" 2>&1 > /dev/null)

    if [[ -n $errors ]]; then
        echo "Problems: $errors"
    else
        echo "No problems"
    fi
}

missing() {
    local catalogue=$1 shelf=$2
    comm -23 <(sort "$catalogue") <(sort "$shelf")
}

duplicates() {
    local shelf=$1 item
    local count=0

    while IFS= read -r item; do
        echo "Duplicate: $item"
        (( count += 1 ))
    done < <(sort "$shelf" | uniq -d)

    echo "Duplicated items: $count"
}

main() {
    local command=$1
    shift

    case $command in
        label | check | problems | missing | duplicates)
            "$command" "$@"
            ;;
        *)
            echo "unknown command: $command" >&2
            return 1
            ;;
    esac
}

main "$@"
