# Design

## Goal

The goal of this exercise is to teach more advanced bash array techniques: joining array elements into a string with `IFS`, splitting a string into an array, slicing arrays, and passing arrays to functions by value and by nameref.

## Learning objectives

- Join all elements of an array into a single string using `"${array[*]}"` and a custom `IFS` separator.
- Split a string into an array using `read -r -a` and a custom `IFS` separator.
- Extract a subarray slice using `"${array[@]:offset:length}"` and `"${array[@]:offset}"`.
- Pass an array's elements to a function by value (`func "${array[@]}"` and `local copy=("$@")`) without mutating the caller's array.
- Pass an array by reference to a function using a nameref (`local -n ref=$1`) to mutate the caller's array in place while avoiding circular name references.

## Out of scope

- Associative arrays (covered in `associative-arrays`).
- Exercising POSIX `sh` positional-parameter list simulation using `set --` (the concept introduction only mentions it).

## Concepts

The Concepts this exercise unlocks are:

- `more-arrays`

## Prerequisites

- `arrays`
- `functions`
