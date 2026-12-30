#!/usr/bin/env bash
# shellcheck disable=SC2034 # the student completes the functions and case branches below

# This script helps Elyse with card game operations.
#
# It uses a subcommand interface: the first argument names the operation,
# and the remaining arguments are that operation's own inputs.
#
# Complete the functions and the `case` branches below.
# Print only the requested output.

# Task 4 helper: receive the bonus card and the elements of the hand by value,
# append the bonus card to a local copy, and print the previewed hand.
preview_with_bonus() {
    : # add your code here
}

# Task 5 helper: receive the name of the hand array and the new card,
# use a nameref (`local -n`) to append the new card in place.
draw_in_place() {
    : # add your code here
}

subcommand=$1
shift

case ${subcommand} in
    format_hand)
        # Task 1: print the hand joined by the first character of the separator.
        #   $1      the separator
        #   $2 ...  the cards in the hand
        sep=$1
        shift
        hand=("$@")
        # add your code here
        ;;

    deal_cards)
        # Task 2: print `count` cards starting at `offset`, space-separated.
        #   $1      the starting offset
        #   $2      the number of cards to deal
        #   $3 ...  the cards in the deck
        offset=$1
        count=$2
        shift 2
        deck=("$@")
        # add your code here
        ;;

    rest_of_deck)
        # Task 3: print all cards from `offset` to the end of the deck, space-separated.
        #   $1      the starting offset
        #   $2 ...  the cards in the deck
        offset=$1
        shift
        deck=("$@")
        # add your code here
        ;;

    preview_bonus)
        # Task 4: call `preview_with_bonus` with "$bonus" and "${hand[@]}",
        # then print the original `hand` on the next line.
        #   $1      the bonus card
        #   $2 ...  the cards in the hand
        bonus=$1
        shift
        hand=("$@")
        # add your code here
        ;;

    draw_card)
        # Task 5: call `draw_in_place` with "hand" and "$new_card",
        # then print the updated `hand`.
        #   $1      the new card
        #   $2 ...  the cards in the hand
        new_card=$1
        shift
        hand=("$@")
        # add your code here
        ;;

    split_hand)
        # Task 6: split the string into the `hand` array, one card per element,
        # then print each card on its own line.
        #   $1      the separator
        #   $2      the string of cards
        sep=$1
        card_string=$2
        # add your code here
        ;;
esac
