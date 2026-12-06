# Design

## Goal

The goal of this exercise is to introduce pipelines and command lists.

## Learning objectives

- Connect commands with the pipe symbol, `|`, to transform a stream of text.
- Chain several commands, each reading the output of the one before it.
- Use the output of `uniq -c` and `sort` to find the most frequent value.
- Run a command only if the previous one succeeds, with `&&`.
- Run a command only if the previous one fails, with `||`.
- Know that the exit status of a command list is the exit status of the last command that was executed.

## Out of scope

- The `pipefail` option, and subshells.
- Redirection, including reading the standard input of the script.
- Functions, including a `die` function.
- Grouping commands with `{ ...; }`.
- Combining `&&` and `||` in the form `A && B || C`.
- Combining a pipeline of text tools into a single `awk` command.
- Validating the input.

## Concepts

The Concepts this exercise unlocks are:

- `pipelines`

## Prerequisites

- `quoting`
