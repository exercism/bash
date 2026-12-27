# Design

## Goal

The goal of this exercise is to introduce variable scope.

## Learning objectives

- Use `local` to stop a function changing variables outside it.
- Use dynamic scoping to assign variables that the caller declared.
- Use dynamic scoping to give a called function a different value for a variable.
- Use `declare -g` to assign a global variable past a caller's local one.
- Make a global read-only variable from inside a function.
- Use a subshell to discard changes to variables.

## Out of scope

- `local -x` and exporting variables.
- Inspecting variables with `declare -p`.
- Other `declare` attributes.

## Concepts

The Concepts this exercise unlocks are:

- `scope`

## Prerequisites

- `environment`

## Testing note

The tests load the script with `source` and call its functions, because a function's effect on variables cannot be seen by running the script.
