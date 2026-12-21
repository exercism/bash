#!/usr/bin/env bash

cmd_write() {
    local file=$1
    local content=$2

    set -C
    printf '%s\n' "$content" > "$file"
}

cmd_overwrite() {
    local file=$1
    local content=$2

    set -C
    printf '%s\n' "$content" >| "$file"
}

cmd_patterns() {
    local text=$1
    local token

    set -f
    # shellcheck disable=SC2086 # intentional word splitting with globbing disabled
    for token in $text; do
        printf '%s\n' "$token"
    done
    set +f
}

cmd_prepend() {
    local header=$1
    local line
    shift

    set -- "NOTE: $header" "$@"
    for line in "$@"; do
        printf '%s\n' "$line"
    done
}

cmd_trace() {
    local label=$1
    local value=$2
    local PS4='+ trace: '

    set -x
    printf '%s=%s\n' "$label" "$value"
    set +x
}

cmd_disable() {
    local opt=$1

    case "$opt" in
        C|e|f|u)
            ;;
        *)
            printf 'Error: unsupported option -%s\n' "$opt" >&2
            return 1
            ;;
    esac

    if [[ $- == *"$opt"* ]]; then
        set "+$opt"
        printf 'disabled: %s\n' "$opt"
    else
        printf 'already off: %s\n' "$opt"
    fi
}

cmd_check() {
    local helper=$1
    local arg
    shift

    set -e
    for arg in "$@"; do
        if "$helper" "$arg"; then
            printf 'ok: %s\n' "$arg"
        else
            printf 'fail: %s\n' "$arg"
        fi
    done
}

cmd_pipe() {
    local first=$1
    local second=$2

    set -o pipefail
    "$first" | "$second"
}

main() {
    if (( $# < 1 )); then
        printf 'Error: missing command\n' >&2
        exit 1
    fi

    local command=$1
    shift

    case "$command" in
        write)
            cmd_write "$@"
            ;;
        overwrite)
            cmd_overwrite "$@"
            ;;
        patterns)
            cmd_patterns "$@"
            ;;
        prepend)
            cmd_prepend "$@"
            ;;
        trace)
            cmd_trace "$@"
            ;;
        disable)
            cmd_disable "$@"
            ;;
        check)
            cmd_check "$@"
            ;;
        pipe)
            cmd_pipe "$@"
            ;;
        *)
            printf 'Error: unknown command %s\n' "$command" >&2
            exit 1
            ;;
    esac
}

main "$@"
