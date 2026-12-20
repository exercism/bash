# Design

## Goal

The goal of this exercise is to introduce parsing short command-line options with the `getopts` builtin.

## Learning objectives

- Parse boolean flags (including bundled flags) with `getopts` in a `while`/`case` loop.
- Parse options that require arguments using `:` in the _optstring_ and `OPTARG`.
- Discard parsed options with `shift "$((OPTIND - 1))"` and respect `--` and first-non-option stopping rules.
- Handle unknown options and missing option arguments in silent mode (leading `:`), writing errors to stderr and exiting non-zero.
- Provide a `-h` help option using a `usage` function and a heredoc.

## Out of scope

- Using `getopts` inside a function (`local OPTIND=1 OPTARG`).
- Long options (`--help`, `--size=large`) and external GNU `getopt`.
- Reordering options that appear after positional arguments.
- Validating option values (such as restricting size to a fixed list).
- Suppressing default-mode diagnostics with `OPTERR=0`.

## Concepts

The Concepts this exercise unlocks are:

- `getopts`

## Prerequisites

- `functions`
- `heredocs`
