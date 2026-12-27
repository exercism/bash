#!/usr/bin/env bash

subcommand=$1
shift

declare -A inventory=()

case ${subcommand} in
    create_inventory)
        pairs=("$@")
        for ((i = 0; i < ${#pairs[@]}; i += 2)); do
            inventory[${pairs[i]}]=${pairs[i + 1]}
        done
        echo "${#inventory[@]}"
        ;;

    check_item)
        item=$1
        shift
        pairs=("$@")
        for ((i = 0; i < ${#pairs[@]}; i += 2)); do
            inventory[${pairs[i]}]=${pairs[i + 1]}
        done
        if [[ -v 'inventory[$item]' ]]; then
            printf 'found: %s\n' "${inventory[$item]}"
        else
            echo "missing"
        fi
        ;;

    update_item)
        item=$1
        new_value=$2
        shift 2
        pairs=("$@")
        for ((i = 0; i < ${#pairs[@]}; i += 2)); do
            inventory[${pairs[i]}]=${pairs[i + 1]}
        done
        inventory[$item]="$new_value"
        echo "${#inventory[@]}"
        printf '%s -> %s\n' "$item" "${inventory[$item]}"
        ;;

    remove_item)
        item=$1
        shift
        pairs=("$@")
        for ((i = 0; i < ${#pairs[@]}; i += 2)); do
            inventory[${pairs[i]}]=${pairs[i + 1]}
        done
        unset 'inventory[$item]'
        echo "${#inventory[@]}"
        ;;

    list_inventory)
        pairs=("$@")
        for ((i = 0; i < ${#pairs[@]}; i += 2)); do
            inventory[${pairs[i]}]=${pairs[i + 1]}
        done
        for item in "${!inventory[@]}"; do
            printf '%s: %s\n' "$item" "${inventory[$item]}"
        done
        ;;
esac
