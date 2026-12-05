# Hints

## General

- There must be _no spaces_ around the `=` in a variable assignment.
- Use `$name` or `${name}` to get the value of a variable.
- Quote parameter expansions: `"$name"`.
- Use `${name:-default}` to provide a default value when a variable is empty or unset.
- Use good variable names: lowercase, and descriptive.

## 1. Define the expected oven time in minutes

- Assign the value to a variable, then use [`echo`][echo] with the variable inside a double-quoted string.
- Braces can separate the variable name from surrounding text: `"${name}text"`.

## 2. Calculate the remaining oven time in minutes

- The first command-line argument is the [positional parameter][positional] `$1`.
- Use the `${name:-default}` form to handle a missing argument: it works with positional parameters too.
- [Arithmetic expansion][arithmetic] expands to the result of a calculation: `result=$(( 7 - 2 ))`.
- Inside `$(( ))`, you can use variable names without the `$`.

## 3. Calculate the preparation time in minutes

- The second command-line argument is `$2`.
- Remember to provide a default for a missing argument.
- Use `*` to multiply inside `$(( ))`.
- Store the minutes per layer in a variable, so the number 2 has a name.

## 4. Calculate the total working time in minutes

- `$(( a + b ))` adds two numbers.
- You can reuse the variables you have already assigned.

[echo]: https://www.gnu.org/software/bash/manual/bash.html#Bash-Builtins
[positional]: https://www.gnu.org/software/bash/manual/bash.html#Positional-Parameters
[arithmetic]: https://www.gnu.org/software/bash/manual/bash.html#Arithmetic-Expansion
