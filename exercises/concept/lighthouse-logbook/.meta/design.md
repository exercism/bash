# Design

## Goal

The goal of this exercise is to introduce redirection.

## Learning objectives

- Write the standard output of a command to a file with `>`, replacing its contents.
- Append to a file with `>>`.
- Make a command read its standard input from a file with `<`.
- Redirect standard error with `2>` and `2>>`.
- Send standard error to the same destination as standard output with `2>&1`.
- Write diagnostics to standard error with `>&2`.
- Discard unwanted output with `/dev/null`.
- Give more than one redirection to a command, and know that they are processed from left to right.

## Out of scope

- Creating file descriptors with `exec`.
- The `&>` and `&>>` shorthands.
- Here documents and here strings.
- Process substitution.
- Conditionals, loops and functions.
- Validating the input.

## Concepts

The Concepts this exercise unlocks are:

- `redirection`

## Prerequisites

- `pipelines`
