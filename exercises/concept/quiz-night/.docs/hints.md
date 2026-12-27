# Hints

## General

- A variable assigned in a function is global, unless the function declares it.
- Quote your expansions: names and teams may contain spaces.
- The Bash manual describes [shell functions][functions] and [the `declare` builtin][builtins].

## 1. Total the points

- Every variable that the function uses for itself needs to be declared, including a loop variable.

## 2. Read a score card

- The caller has already declared the variables, so think about what `local` would do here.
- [Parameter expansion][param-exp] can remove the part of a string before or after a colon.

## 3. Cheer for a team

- A function can see the local variables of the function that called it.

## 4. Crown the winner

- A plain assignment changes the nearest variable with that name.
- The `declare` builtin has an option to assign the global variable.
- That option needs bash 4.2 or later; the bash that comes with macOS is older.

## 5. Fix the number of rounds

- `readonly` changes the nearest variable with that name.
- The `declare` builtin can combine the global and read-only options.

## 6. Have a practice round

- A subshell starts as a copy of the current shell.
- The positional parameters can hold a command as well as its arguments.

[functions]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Functions
[builtins]: https://www.gnu.org/software/bash/manual/bash.html#Bash-Builtins
[param-exp]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
