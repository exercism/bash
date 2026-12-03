#!/usr/bin/env bash

subcommand=$1
shift

# `cards` holds the stack of cards.
# Operations that take a parameter collect it here first.
parameter=
cards=("$@")

case ${subcommand} in
    get_card)
        # Task 1
        parameter=$1
        shift
        cards=("$@")
        echo "${cards[parameter]}"
        ;;

    set_card)
        # Task 2
        parameter=$1
        card=$2
        shift 2
        cards=("$@")
        cards[parameter]=$card
        echo "${cards[@]}"
        ;;

    insert_at_top)
        # Task 3
        parameter=$1
        shift
        cards=("$@")
        cards+=("$parameter")
        echo "${cards[@]}"
        ;;

    remove_card)
        # Task 4
        parameter=$1
        shift
        cards=("$@")
        unset "cards[parameter]"
        echo "${cards[@]}"
        ;;

    remove_at_top)
        # Task 5
        size=${#cards[@]}
        # `unset "cards[-1]"` is an error, so only remove a card when there is one.
        if (( size > 0 )); then
            unset "cards[size-1]"
        fi
        echo "${cards[@]}"
        ;;

    insert_at_bottom)
        # Task 6
        parameter=$1
        shift
        cards=("$@")
        new_cards=("$parameter")
        for card in "${cards[@]}"; do
            new_cards+=("$card")
        done
        echo "${new_cards[@]}"
        ;;

    remove_at_bottom)
        # Task 7
        size=${#cards[@]}
        new_cards=()
        for (( index = 1; index < size; index++ )); do
            new_cards+=("${cards[index]}")
        done
        echo "${new_cards[@]}"
        ;;

    check_size)
        # Task 8
        parameter=$1
        shift
        cards=("$@")
        if (( ${#cards[@]} == parameter )); then
            echo true
        else
            echo false
        fi
        ;;
esac
