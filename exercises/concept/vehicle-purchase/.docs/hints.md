# Hints

## General

- Quote your variable expansions in conditional expressions when you use `[` or `test`.
  Inside `[[ ... ]]`, variables are not split or glob-expanded, but quoting the right-hand side of `==` makes it match literally.
- Read about [conditional constructs][conditional-constructs] in the bash manual, or the track's conditionals concept page.

## 1. Determine if you will need a license

- Use an [`if` command][conditional-constructs] with an `else` branch.
- Use `[[ ... ]]` to compare the kind with `==`.
- Inside `[[ ... ]]`, you can combine two comparisons with `||`.

## 2. Choose between two potential vehicles to buy

- Inside `[[ ... ]]`, the `<` operator compares strings in dictionary order.
- Store the winning option in a variable, then build the sentence once.

## 3. Calculate an estimation for the price of a used vehicle

- Start by determining the percentage based on the age of the vehicle.
  Use an `if`, `elif`, `else` command.
- Compare numbers with `<` and `>` inside an [arithmetic conditional][conditional-constructs], `(( ... ))`.
  Inside `[[ ... ]]`, those operators compare strings instead.
- To calculate the result, apply the percentage to the original price.
  For example, 30% of `x` can be calculated with arithmetic expansion: `$(( x * 30 / 100 ))`.

[conditional-constructs]: https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
