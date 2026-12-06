# Hints

## General

- Read about [shell arithmetic][arithmetic] in the bash manual, or the track's arithmetic concept page.
- Use [arithmetic expansion][expansion], `$(( ... ))`, to get the value of a calculation.
- Inside an arithmetic context, variables you have named do not need a `$`, but positional parameters such as `$1` do.
- Division discards the fractional part of the result.

## 1. Find the success rate

- Use an `if` command with `elif` branches.
- Compare numbers inside the [arithmetic command][conditional], `(( ... ))`.
- If you check the speeds in order, each condition needs only one comparison.

## 2. Calculate the production per hour

- Multiply the speed by the number of cars produced for one step of speed.

## 3. Calculate the working cars per hour

- A percentage of a number is the number times the percentage, divided by 100.
- The order of the operations matters: dividing a number smaller than 100 by 100 gives zero.

## 4. Calculate the working cars per minute

- Start with the calculation from the previous task.
- Convert from cars per hour to cars per minute.

## 5. Load the cars for shipping

- Division tells you how many times one number fits completely into another, which is the number of full trains.
- The remainder operator tells you what is left over after that division.
  Look for both operators in the table of operators in the introduction.

## 6. Expand the factory

- Doubling again and again is a power of 2.
- Bash has an exponentiation operator: look for it in the table of operators in the introduction.

[arithmetic]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Arithmetic
[expansion]: https://www.gnu.org/software/bash/manual/bash.html#Arithmetic-Expansion
[conditional]: https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
