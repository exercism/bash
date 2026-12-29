# Design

## Goal

The goal of this exercise is to introduce parameter expansion.

## Learning objectives

- Remove a prefix or a suffix that matches a pattern, choosing the shortest or the longest match.
- Replace every match of a pattern, or only a match at the end of a value.
- Change a value to lowercase, or change its first character to uppercase.
- Find the length of a value and take substrings of it.
- Supply a default for a missing value, and add text only when a value is present.
- Stop with an error message when a required value is missing.
- Quote a variable used in a pattern, so that it matches literally.

## Out of scope

- Assigning a default with `:=`.
- The forms without a colon, such as `${name-word}`.
- Negative offsets in substring expansion.
- Using `&` in a replacement.
- Changing a whole value to uppercase with `^^`, or its first character to lowercase with `,`.

## Concepts

The Concepts this exercise unlocks are:

- `parameter-expansion`

## Prerequisites

- `conditionals`

## Testing note

The tests run the script as a black box, so they cannot require parameter expansion: a student can pass them using other programs.
