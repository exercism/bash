# Design

## Goal

The goal of this exercise is to introduce quoting in Bash scripts.

## Learning objectives

- Use double quotes to include a variable's value in a string.
- Embed literal double quotes inside a double-quoted string with a backslash.
- Use single quotes to prevent every expansion.
- Quote parameter expansions so a value containing spaces stays a single word.
- Quote parameter expansions so glob characters in a value are not expanded to file names.
- See the effect of quoting, by contrasting a quoted pattern with one where the unquoted `*` expands to file names.
- Quote part of a word, so a wildcard is expanded while a variable's value stays literal.
- Know that quoting preserves repeated whitespace.

## Out of scope

- Changing `IFS`.
- Disabling filename expansion with `set -f` or tuning it with `shopt`.
- Extended glob patterns and character-class details.
- Embedding a single quote in a single-quoted string, and `$'...'` quoting.
- Requiring loops: students may use one to list the matching files, as previewed in the introduction, but it is not a learning objective.
- Practicing quoting inside arrays and `[[ ]]` tests.
- Practicing quoting in pipelines, such as the arguments of `tr` (the introduction shows this as an example).

## Concepts

The Concepts this exercise unlocks are:

- `quoting`

## Prerequisites

- `variables`
