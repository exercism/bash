#!/usr/bin/env bash

file=$1
extension=$2
note=$3

# Task 1
echo "Looking at \"${file}\""

# Task 2
cat "$file"

# Task 3
# shellcheck disable=SC2016
echo 'Careful: rm * deletes everything and $HOME is your home directory'

# Task 4
echo "Pattern: *.${extension}"
# Only the * is unquoted, so only the * is expanded.
printf '%s\n' *."$extension"

# Task 5
echo "Note: ${note}"
