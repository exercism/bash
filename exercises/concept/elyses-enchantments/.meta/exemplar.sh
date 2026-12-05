#!/usr/bin/env bash

subcommand=$1
shift

case ${subcommand} in
    get_card)
        # Task 1
        index=$1
        shift
        cards=("$@")
        echo "${cards[index]}"
        ;;

    set_card)
        # Task 2
        index=$1
        card=$2
        shift 2
        cards=("$@")
        cards[index]=$card
        echo "${cards[@]}"
        ;;

    insert_at_top)
        # Task 3
        new_card=$1
        shift
        cards=("$@")
        cards+=("$new_card")
        echo "${cards[@]}"
        ;;

    remove_card)
        # Task 4
        index=$1
        shift
        cards=("$@")
        unset "cards[index]"
        echo "${cards[@]}"
        ;;

    remove_at_top)
        # Task 5
        cards=("$@")
        size=${#cards[@]}
        # `unset "cards[-1]"` is an error, so only remove a card when there is one.
        if (( size > 0 )); then
            unset "cards[size-1]"
        fi
        echo "${cards[@]}"
        ;;

    insert_at_bottom)
        # Task 6
        new_card=$1
        shift
        cards=("$@")
        new_cards=("$new_card")
        for card in "${cards[@]}"; do
            new_cards+=("$card")
        done
        echo "${new_cards[@]}"
        ;;

    remove_at_bottom)
        # Task 7
        cards=("$@")
        size=${#cards[@]}
        new_cards=()
        for (( index = 1; index < size; index++ )); do
            new_cards+=("${cards[index]}")
        done
        echo "${new_cards[@]}"
        ;;

    check_size)
        # Task 8
        size=$1
        shift
        cards=("$@")
        if (( ${#cards[@]} == size )); then
            echo true
        else
            echo false
        fi
        ;;
esac
