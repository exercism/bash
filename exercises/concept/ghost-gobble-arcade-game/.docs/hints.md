# Hints

## General

- Inside a function, `$1`, `$2` and so on are the arguments of the function.
- Giving those arguments names, with local variables, makes a function easier to read.

## 1. Eat a ghost

- The exit status of a function is the exit status of the last command that it ran.
- The [conditional construct][conditional] `[[ ... ]]` has an exit status, so you may not need an `if` command or `return`.
- Both conditions must be true.

## 2. Score points

- Only one of the conditions needs to be true.

## 3. Lose the game

- A function is called like any other command.
- Writing `!` before a command inverts its exit status.
  For example, `! grep -q word file` succeeds when the word is absent.
- The `&&` operator runs the next command only if the previous one succeeded.

## 4. Win the game

- This is similar to the previous task.
- Pass on to `lost` only the arguments that it needs.

## 5. Count the points

- Loop over all the arguments with `"$@"`.
- A `case` command can choose the number of points for each argument.
- Start the total at zero, and add to it with an [arithmetic command][arithmetic].
- A function produces a result by printing it.

## 6. Show the scoreboard

- Use command substitution, `$( ... )`, to capture what `points` prints.
- Pass all the arguments on to `points`.

[conditional]: https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
[arithmetic]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Arithmetic
