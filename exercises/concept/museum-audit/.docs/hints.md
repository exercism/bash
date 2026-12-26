# Hints

## General

- Quote your expansions: the names of items and files may contain spaces.
- The Bash manual describes [command substitution][command-substitution] and [process substitution][process-substitution].

## 1. Label an exhibit

- The `dirname` command removes the last part of a path, and the `basename` command keeps only the last part.
- The gallery is the last part of the path's parent directory.
- One command substitution can be placed inside another.

## 2. Check a piece of equipment

- Standard error can be redirected to wherever standard output currently goes.
- Immediately after `var=$(command)`, the special variable `$?` holds the exit status of `command`.
- If you use `local`, declare the variable first and assign it on a separate line.

## 3. Report only the problems

- Redirections are applied from left to right, so their order matters.
- A conditional expression can test whether a string is empty.

## 4. Find the missing items

- `comm` expects two filenames, and the files must be sorted.
- A process substitution can be used wherever a filename is expected.

## 5. Count the duplicates

- Read the repeated items with a `while read` loop, and add to a counter inside the loop.
- A loop at the end of a pipeline runs in a subshell, so the counter would be lost.
- A loop can instead take its input from a process substitution, using a redirection.

[command-substitution]: https://www.gnu.org/software/bash/manual/bash.html#Command-Substitution
[process-substitution]: https://www.gnu.org/software/bash/manual/bash.html#Process-Substitution
