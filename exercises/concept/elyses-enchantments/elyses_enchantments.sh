#!/usr/bin/env bash
# shellcheck disable=SC2034 # the student completes the case branches below

# This script helps Elyse practise her card tricks.
#
# It uses a subcommand interface: the first argument names the operation,
# and the remaining arguments are that operation's own inputs.
# The cards of the stack are always the last arguments, ordered from the
# top card to the bottom card.
#
# The `case` structure and the argument handling below are written for you.
# Add your code above the `;;` that ends each branch: the branch's comment
# says what it must print.
# Print only the requested output.

subcommand=$1
# `shift` discards $1, so that `"$@"` now holds the operation's own arguments.
shift

# `cards` holds the stack of cards.
# Operations that take a parameter collect it here first.
parameter=
cards=("$@")

case ${subcommand} in
    get_card)
        # Task 1: print the card at the given position.
        #   $1      the position
        #   $2 ...  the cards in the stack
        parameter=$1
        shift
        cards=("$@")
        # add your code here
        ;;

    set_card)
        # Task 2: replace the card at the given position, then print the stack.
        #   $1      the position
        #   $2      the card to exchange with
        #   $3 ...  the cards in the stack
        parameter=$1
        card=$2
        shift 2
        cards=("$@")
        # add your code here
        ;;

    insert_at_top)
        # Task 3: add the given card to the top of the stack, then print the stack.
        #   $1      the card to insert
        #   $2 ...  the cards in the stack
        parameter=$1
        shift
        cards=("$@")
        # add your code here
        ;;

    remove_card)
        # Task 4: remove the card at the given position, then print the stack.
        #   $1      the position
        #   $2 ...  the cards in the stack
        parameter=$1
        shift
        cards=("$@")
        # add your code here
        ;;

    remove_at_top)
        # Task 5: remove the top card, then print the stack.
        #   $1 ...  the cards in the stack
        # add your code here
        ;;

    insert_at_bottom)
        # Task 6: add the given card to the bottom of the stack, then print the stack.
        #   $1      the card to insert
        #   $2 ...  the cards in the stack
        parameter=$1
        shift
        cards=("$@")
        # add your code here
        ;;

    remove_at_bottom)
        # Task 7: remove the bottom card, then print the stack.
        #   $1 ...  the cards in the stack
        # add your code here
        ;;

    check_size)
        # Task 8: print "true" if the stack holds the given number of cards,
        #         and "false" if it does not.
        #   $1      the expected size of the stack
        #   $2 ...  the cards in the stack
        parameter=$1
        shift
        cards=("$@")
        # add your code here
        ;;
esac
