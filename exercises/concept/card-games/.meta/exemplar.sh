#!/usr/bin/env bash

preview_with_bonus() {
    local bonus=$1
    shift
    local copy=("$@")
    copy+=("$bonus")
    printf '%s\n' "${copy[*]}"
}

draw_in_place() {
    local -n cards=$1
    local new_card=$2
    cards+=("$new_card")
}

subcommand=$1
shift

case ${subcommand} in
    format_hand)
        sep=$1
        shift
        hand=("$@")
        (
            IFS=$sep
            printf '%s\n' "${hand[*]}"
        )
        ;;

    deal_cards)
        offset=$1
        count=$2
        shift 2
        deck=("$@")
        dealt=("${deck[@]:offset:count}")
        printf '%s\n' "${dealt[*]}"
        ;;

    rest_of_deck)
        offset=$1
        shift
        deck=("$@")
        rest=("${deck[@]:offset}")
        printf '%s\n' "${rest[*]}"
        ;;

    preview_bonus)
        bonus=$1
        shift
        hand=("$@")
        preview_with_bonus "$bonus" "${hand[@]}"
        printf '%s\n' "${hand[*]}"
        ;;

    draw_card)
        new_card=$1
        shift
        hand=("$@")
        draw_in_place "hand" "$new_card"
        printf '%s\n' "${hand[*]}"
        ;;

    split_hand)
        sep=$1
        card_string=$2
        IFS=$sep read -r -a hand <<< "$card_string"
        printf '%s\n' "${hand[@]}"
        ;;
esac
