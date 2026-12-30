# Hints

## General

- Always quote array expansions: `"${array[@]}"` preserves each element as a separate word, and `"${array[*]}"` joins all elements into a single string without further word-splitting or globbing.
- See the [GNU Bash Manual on Arrays][bash-arrays] for full details.

## 1. Format a hand as a separated string

- `"${array[*]}"` joins all elements of `array` using the first character of `IFS`.
- You can set `IFS` inside a subshell `( ... )` or locally inside a function (`local IFS=...`) so the change does not affect the rest of the script.
- See the [GNU Bash Manual on Word Splitting/IFS][bash-ifs].

## 2. Deal a slice of cards from a deck

- Use array slicing syntax `"${array[@]:offset:length}"` to expand a subarray starting at `offset` with at most `length` elements.
- Capture the slice into a new array and print it with `"${slice[*]}"`.
- See the [GNU Bash Manual on Shell Parameter Expansion][bash-param-exp].

## 3. Take the rest of the deck

- Omitting the length in `"${array[@]:offset}"` expands from `offset` through the end of the array.

## 4. Preview a bonus card without modifying the hand

- Pass the bonus card and the array elements (`"${array[@]}"`) as separate arguments to the helper function.
- Inside the function, capture the first argument, `shift`, and collect the remaining arguments into a local array (`local copy=("$@")`).
- Modifying `copy` inside the function leaves the caller's array untouched.

## 5. Draw a card into the hand in place

- Pass the array's **name** as a string (rather than `"${array[@]}"`) along with the new card.
- Inside the function, declare a nameref (`local -n <ref>=$1`) using a local variable name different from the caller's array name to avoid a circular name reference warning.
- Appending to the nameref with `+=` mutates the caller's array directly.
- See the [GNU Bash Manual on Shell Parameters / Namerefs][bash-nameref].

## 6. Split a string into a hand of cards

- The [`read` builtin][bash-read] with the `-a` option stores the words of a line in an array.
- Set `IFS` to the separator just for the `read` command: `IFS=... read ...`.
- A here string (`<<< "$string"`) provides a string as the input of a command.
- Use `printf` with a newline in the format string to print each element on its own line.
  It prints an empty line even when the array is empty.

[bash-arrays]: https://www.gnu.org/software/bash/manual/bash.html#Arrays
[bash-ifs]: https://www.gnu.org/software/bash/manual/bash.html#Word-Splitting
[bash-param-exp]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
[bash-nameref]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameters
[bash-read]: https://www.gnu.org/software/bash/manual/bash.html#index-read
