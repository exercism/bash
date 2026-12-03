# Design

## Goal

The goal of this exercise is to introduce looping in bash scripts.

## Learning objectives

- Use a `for` loop to iterate over the arguments in `"$@"`.
- Use `continue` to skip to the next iteration of a loop.
- Use `break` to leave a loop early.
- Use an arithmetic `for` loop to repeat commands a given number of times.
- Use a `while` loop to repeat commands while a condition is true.
- Read the lines of a file with `while IFS= read -r`.
- Process the last line of a file that does not end with a newline.

## Out of scope

- The `until` loop.
- Infinite loops, and the do-while pattern.
- Nested loops.
- Looping over the results of filename expansion or command substitution.
- Arrays.
- Functions.
- The `case` and `shift` commands: the stub provides them to select the task.
- Redirection, other than providing a file as the input of a `while` loop.
- Validating the input.

## Concepts

The Concepts this exercise unlocks are:

- `looping`

## Prerequisites

- `conditionals`
