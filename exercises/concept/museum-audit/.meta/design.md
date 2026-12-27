# Design

## Goal

The goal of this exercise is to introduce command substitution and process substitution.

## Learning objectives

- Use `$(command)` to put the output of a command into a string, including nested command substitutions.
- Check the exit status of a command substitution.
- Capture standard error together with standard output using `2>&1`.
- Capture only standard error, understanding that the order of redirections matters.
- Use `<(command)` to give a program a "file" to read.
- Use `done < <(command)` to set variables in the current shell while reading a command's output.

## Out of scope

- Writing to a process with `>(command)`.
- Capturing both streams into separate variables.
- Trailing newline removal and how to work around it.
- The `$(< file)` shortcut.

## Concepts

The Concepts this exercise unlocks are:

- `io-continued`

## Prerequisites

- `functions`
- `heredocs`

## Testing note

The tests run the script as a black box, so they cannot require process substitution: a student can pass tasks 4 and 5 using temporary files.
