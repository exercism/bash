# Hints

## General

- Use a `while getopts ...; do` loop paired with a `case` statement to inspect each option letter.
- Set default values for each variable before the loop starts.
- See the [GNU Bash Reference Manual entry for `getopts`][bash-getopts] for full details on `OPTIND` and `OPTARG`.

## 1. Parse drink flags

- Letters without a following colon in the _optstring_ represent boolean flags.
- `getopts` handles bundled flags like `-id` automatically by returning one letter per loop iteration.

## 2. Parse options with arguments

- Place a colon (`:`) immediately after an option letter in the _optstring_ to indicate that it requires an argument.
- Read the argument value from `OPTARG` and quote the expansion when assigning it so spaces are preserved.
- Test whether `milk` is non-empty with `[[ -n $milk ]]` before appending `with <milk> milk`.

## 3. Handle remaining positional arguments and `--`

- After the `while` loop ends, use `shift` with `"$((OPTIND - 1))"` to discard the parsed options (including `--` if present).
- Check `$#` in an arithmetic conditional to see whether any positional arguments remain.
- `"$*"` joins the remaining positional parameters using the first character of `IFS` (a space by default).
- See the [GNU Bash Reference Manual entry for `shift`][bash-shift].

## 4. Handle invalid options and missing arguments

- Prefix the _optstring_ with a leading colon (`:`) to enable silent error reporting.
- In silent mode, match `:` for a missing argument and `'?'` (quoted so `case` does not treat it as a wildcard) for an unknown option.
- The offending option letter is stored in `OPTARG` in both cases.
- Redirect error messages to standard error with `>&2` and exit with a non-zero status such as `1`.

## 5. Add a help option

- Define a `usage` function that prints the help text using a [here document][bash-heredoc] and `$0` for the script name.
- Call `usage` and exit with status `0` inside the `h` branch of your `case` statement.
- When calling `usage` on an error, redirect its output with `>&2`.

[bash-getopts]: https://www.gnu.org/software/bash/manual/bash.html#index-getopts
[bash-shift]: https://www.gnu.org/software/bash/manual/bash.html#index-shift
[bash-heredoc]: https://www.gnu.org/software/bash/manual/bash.html#Here-Documents
