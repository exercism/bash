# Hints

## General

- Associative arrays **must** be declared with `declare -A` before assigning keys.
- Keys in associative arrays are unordered; do not rely on a specific iteration order.

## 1. Create an inventory and count its items

- First, collect the arguments into an indexed array (`pairs=("$@")`).
  Then declare an empty associative array, and use an arithmetic `for` loop stepping by 2 (`for ((i = 0; i < ${#pairs[@]}; i += 2))`) to assign each key-value pair.
- Use `"${#array[@]}"` to get the number of keys in the associative array.
- See the [GNU Bash Manual on Arrays][bash-arrays].

## 2. Check an item in the inventory

- Use `[[ -v 'array[$key]' ]]` to check whether a key exists in the associative array, even when its value is an empty string.
  The single quotes keep the check correct for keys containing special characters.
- Access the value for a key with `${array[$key]}`.
- See the [GNU Bash Manual on Bash Conditional Expressions][bash-cond].

## 3. Add or update an item

- Assign or overwrite a key with `array[$key]="$value"`.
- Print `"${#array[@]}"` on the first line and the `key -> value` line on the second.

## 4. Remove an item from the inventory

- Use `unset` with single quotes around the array subscript (`unset 'array[$key]'`) so keys containing spaces or glob characters are not expanded by the shell before `unset` runs.
- See the [GNU Bash Manual on Shell Builtin Commands][bash-unset].

## 5. List all items in the inventory

- Iterate over the keys with `for key in "${!array[@]}"; do`.
- Inside the loop, look up each key's value with `${array[$key]}`.

[bash-arrays]: https://www.gnu.org/software/bash/manual/bash.html#Arrays
[bash-cond]: https://www.gnu.org/software/bash/manual/bash.html#Bash-Conditional-Expressions
[bash-unset]: https://www.gnu.org/software/bash/manual/bash.html#Bourne-Shell-Builtins
