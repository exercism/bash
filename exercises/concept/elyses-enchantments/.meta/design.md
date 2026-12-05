# Design

## Goal

The goal of this exercise is to introduce numerically-indexed arrays in bash scripts.

## Learning objectives

- Create an array by assigning a parenthesized list of elements to a variable.
- Create an empty array with `array=()`.
- Append elements to an array with `array+=("$value")`.
- Collect a variable number of command-line arguments into an array.
- Access an element with `${array[index]}`, and know that a missing index expands to an empty string.
- Use a variable as an index without the `$`: `${array[position]}`.
- Assign to a single element with `array[index]=$value`.
- Remove an element with `unset 'array[index]'`, and know that the remaining elements are not renumbered.
- Find the number of elements in an array with `${#array[@]}`.
- Iterate over the values of an array with `for value in "${array[@]}"`.
- Iterate over the indices of an array with an arithmetic `for` loop.
- Print the elements of an array on one line by passing `"${array[@]}"` to `echo` as arguments.
- Complete the branch of a `case` command that the stub provides.
- Read the `shift` builtin in the provided stub, and understand that it discards already-used positional parameters so `"$@"` holds the rest.

## Out of scope

- Writing a `case` command: the subcommand dispatch structure is provided in the stub, and `case` is documented in the `conditionals` concept.
- Associative arrays.
- Joining the elements into a single string with `"${array[*]}"`, and the `IFS` variable.
- Array slices, such as `"${array[@]:1:2}"` and `"${@:2}"`.
- Sparse arrays created with an explicit index, such as `array=([3]="Pling")`.
- Testing whether an element exists with `[[ -v array[index] ]]`.
- Passing arrays to functions, and namerefs (`local -n`).
- Inspecting an array with `declare -p`.
- Functions and `local` variables.

## Concepts

The Concepts this exercise unlocks are:

- `arrays`

## Prerequisites

- `looping`
