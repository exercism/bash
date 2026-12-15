#!/usr/bin/env bash
# shellcheck disable=SC2034 # the student completes the case branches below

# This script manages a workshop inventory using an associative array.
#
# It uses a subcommand interface: the first argument names the operation,
# and the remaining arguments are that operation's own inputs.
#
# Complete the `case` branches below.
# The `shift` command discards arguments from the front of the argument list,
# so that "$@" holds the remaining `item` and `value` pairs for the inventory.
# Print only the requested output.

subcommand=$1
shift

case ${subcommand} in
    create_inventory)
        # Task 1: populate an associative array `inventory` from alternating
        # item/value pairs in "$@", then print the number of items.
        # add your code here
        ;;

    check_item)
        # Task 2: check whether `item` exists in `inventory`.
        # Print "found: <value>" if it exists, or "missing" otherwise.
        #   $1      the item to check
        #   $2 ...  alternating item/value pairs
        item=$1
        shift
        # add your code here
        ;;

    update_item)
        # Task 3: add or update `item` with `new_value` in `inventory`.
        # Print the item count on line 1, and "<item> -> <value>" on line 2.
        #   $1      the item to add or update
        #   $2      the new value
        #   $3 ...  alternating item/value pairs
        item=$1
        new_value=$2
        shift 2
        # add your code here
        ;;

    remove_item)
        # Task 4: remove `item` from `inventory`, then print the remaining count.
        #   $1      the item to remove
        #   $2 ...  alternating item/value pairs
        item=$1
        shift
        # add your code here
        ;;

    list_inventory)
        # Task 5: print each entry in `inventory` as "<item>: <value>",
        # one per line, in any order.
        #   $1 ...  alternating item/value pairs
        # add your code here
        ;;
esac
