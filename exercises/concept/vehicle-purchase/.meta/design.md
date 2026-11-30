# Design

## Goal

The goal of this exercise is to introduce conditionals in Bash scripts.

## Learning objectives

- Know that a zero exit status is "true" and a non-zero exit status is "false".
- Write an `if` command with `then` and `else` branches.
- Write an `if` command with `elif` branches.
- Use `[[ ... ]]` to compare strings for equality with `==`.
- Combine two comparisons within `[[ ... ]]` with `||`.
- Compare strings in dictionary order with `<` within `[[ ... ]]`.
- Compare integers within `(( ... ))` using `<` and `>`.

## Out of scope

- The `case` command.
- Writing conditions with `[` or `test`, and how they differ from `[[`.
- File tests, the `-n` and `-z` tests, and operators such as `-eq`.
- Pattern matching with `==`, and regular expression matching with `=~`.
- The `!=` operator, `&&` within `[[ ... ]]`, `>` for strings, and negation with `!`.
- Using an ordinary command, or a list of commands, as the condition.
- Using `&&` and `||` between commands as a replacement for `if`.
- Using a number by itself as a `(( ... ))` condition.
- Using `(( ... ))` in loops, or as a standalone command to modify variables.

## Concepts

The Concepts this exercise unlocks are:

- `conditionals`

## Prerequisites

- `quoting`
