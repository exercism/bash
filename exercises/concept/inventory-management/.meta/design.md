# Design

## Goal

The goal of this exercise is to introduce Bash associative arrays: declaring them, populating key-value pairs, checking key existence, updating and removing keys, counting entries, and iterating over keys and values.

## Learning objectives

- Declare an associative array with `declare -A` and populate it with key-value pairs.
- Access a value by key (`${map[$key]}`) and distinguish missing keys from empty-string values using `[[ -v 'map[$key]' ]]`.
- Add or update an entry (`map[$key]="$value"`).
- Remove an entry safely with `unset 'map[$key]'`, including keys with spaces or glob characters.
- Count entries with `"${#map[@]}"` and iterate over keys and values with `"${!map[@]}"`.

## Out of scope

- Passing associative arrays to functions via namerefs (covered in `more-arrays`).
- Arithmetic operations on counts or sorting keys with pipelines.

## Concepts

The Concepts this exercise unlocks are:

- `associative-arrays`

## Prerequisites

- `arrays`
