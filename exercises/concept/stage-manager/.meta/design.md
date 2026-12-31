# Design

## Goal

The goal of this exercise is to introduce environment variables.

## Learning objectives

- Distinguish an exported variable from a shell variable, using `printenv`.
- Use `export` to pass a variable to other programs.
- Set a variable for a single command.
- Use `export -n` to stop exporting a variable while keeping its value.
- Use `source` to read variables from a file into the current shell.

## Out of scope

- Running a command in an empty or modified environment with `env`.
- Changing `PATH`.
- `set -a`.

## Concepts

The Concepts this exercise unlocks are:

- `environment`

## Prerequisites

- `io-continued`

## Testing note

The tests run the script as a black box, so they check what the commands receive rather than how it was done.
For example, `env -u` passes task 4 in place of `export -n`.
