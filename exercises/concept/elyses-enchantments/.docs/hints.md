# Hints

## General

- The number of cards is not known in advance, so store them in an array instead of in separate variables.
- The `case` structure and the argument handling are written for you; you only have to complete each branch.
- That argument handling uses the [`shift` builtin][builtins] to discard the arguments it has already read, so that `"$@"` holds only the ones still to come.
  `shift 2` discards two of them.
  You do not have to write `shift` yourself.
- Create an empty array with `array=()`, and add an element with `array+=("$value")`.
- To put each remaining command-line argument into the array in turn, loop over `"$@"`.
- Quote your expansions, so that a card containing whitespace or glob characters stays in one piece.
- `echo` prints all of its arguments on one line, separated by single spaces.
  Since `"${cards[@]}"` expands to the array's values as separate words, `echo "${cards[@]}"` prints the whole stack on one line.

## 1. Retrieve a card from a stack

- Access an element with `${cards[parameter]}`.
  The curly braces are required.
- The index is an arithmetic context, so you can use a variable name without the `$`.
- If the index does not exist in the array, the expansion is an empty string, not an error.

## 2. Exchange a card in the stack

- Assign to a single element with `cards[parameter]=$card`.
- As with every assignment, there must be no spaces around the `=`.

## 3. Insert a card at the top of the stack

- Append with the `+=` operator and parentheses: `cards+=("$parameter")`.

## 4. Remove a card from the stack

- Use the [`unset` builtin][builtins]: `unset "cards[parameter]"`.
- Quote the argument, otherwise bash tries to expand the square brackets as a filename pattern.
- The remaining elements are not renumbered, so the array now has a gap.
  Printing `"${cards[@]}"` skips the gap, so the printed stack is still correct.

## 5. Remove the top card from the stack

- The number of elements in the array is `${#cards[@]}`, with a `#` before the array name.
- Indices start at zero, so the bottom card's index is one less than the length.
- The index may be an arithmetic expression, so `unset "cards[${#cards[@]}-1]"` removes the bottom card.
- An empty stack has no bottom card.
  Guard the removal with an `if (( ... ))` test on the length, otherwise `unset` writes a `bad array subscript` error message, which the tests count as output.

## 6. Insert a card at the bottom of the stack

- Bash cannot insert an element at the start of an array, so build a new array instead.
- Start the new array with the new card: `new_cards=("$parameter")`.
- Then append each card of the old stack in turn, with a `for` loop over `"${cards[@]}"`.

## 7. Remove a card from the bottom of the stack

- Start with an empty array: `new_cards=()`.
- Loop over the _indices_ with an arithmetic `for` loop that starts at index 1, and append each value:

  ```bash
  size=${#cards[@]}
  for (( index = 1; index < size; index++ )); do
      new_cards+=("${cards[index]}")
  done
  ```

## 8. Check the size of the stack

- Compare two numbers inside an arithmetic conditional, `(( ... ))`.
- Use an `if` command with an `else` branch to choose between `true` and `false`.

[builtins]: https://www.gnu.org/software/bash/manual/bash.html#Bash-Builtins
