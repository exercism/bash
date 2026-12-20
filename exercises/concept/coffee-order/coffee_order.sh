#!/usr/bin/env bash

# Print the usage text for this script.
# Use a heredoc inside a usage() function.

# Parse short options with getopts in silent mode (leading ':').
# Supported options:
#   -h        Show help message and exit 0
#   -i        Make the drink iced (default: hot)
#   -d        Make the drink decaf (default: regular)
#   -s SIZE   Set the cup size (default: medium)
#   -m MILK   Add milk of the specified type (optional)
#
# Error handling (silent mode):
#   Missing argument (':') -> print "Error: option -X requires an argument" to stderr and exit 1
#   Unknown option ('?')   -> print "Error: unknown option -X" to stderr and exit 1

# Discard parsed options using shift and OPTIND.
# Use the remaining positional arguments as the drink name (default: coffee).

# Print the formatted order:
#   Order: <temp> <caff> <size> <drink>
# or, when -m is provided:
#   Order: <temp> <caff> <size> <drink> with <milk> milk
