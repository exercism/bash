# Introduction to Option Parsing with getopts

Writing a shell script that relies only on positional arguments gives it a different look-and-feel from external commands: users have to remember which arguments the script takes and in which exact order.

`getopts` is a shell builtin to parse short options (also called flags) such as `-v` or `-o file`.
With it, your scripts and functions can look and behave like familiar external commands such as `grep`, without you having to write your own argument-parsing loop.

## Basic Syntax

`getopts` is typically used inside a `while` loop paired with a `case` statement:

```bash
while getopts 'optstring' name; do
    case "$name" in
        ...
    esac
done
```

Each call to `getopts` reads the next option from the positional parameters (`$@`):

- The first argument is the **optstring**, which lists the valid option letters.
- A plain letter (like `v`) is a boolean flag that takes no argument.
- A letter followed by a colon (like `f:`) requires an argument, which `getopts` stores in the special `OPTARG` variable.
- The second argument (`name`) is a variable name you choose to receive the option letter on each iteration.
- `getopts` returns exit status `0` while options remain, and a non-zero status when option parsing is finished.
- As a reminder, `while` keeps looping until its test command exits with a non-zero status.

## Error Reporting Modes

### Silent Mode (Recommended)

Prefixing the optstring with a colon (`:`) puts `getopts` into **silent mode**.
Instead of printing its own error messages, `getopts` reports errors through the variable you named and `OPTARG`:

- **Unknown option:** `name` is set to `?`, and `OPTARG` holds the invalid option character.
- **Missing option argument:** `name` is set to `:`, and `OPTARG` holds the option character that was missing its argument.

This gives you full control over error messages and exit codes:

```bash
#!/usr/bin/env bash

verbose=false
output=""

while getopts ':vo:' opt; do
    case "$opt" in
        v)
            verbose=true
            ;;
        o)
            output="$OPTARG"
            ;;
        :)
            printf 'Error: option -%s requires an argument.\n' "$OPTARG" >&2
            exit 1
            ;;
        \?)
            printf 'Error: unknown option -%s.\n' "$OPTARG" >&2
            exit 1
            ;;
    esac
done
```

Note that `\?` is escaped with a backslash so `case` matches a literal `?` character rather than treating `?` as a wildcard that matches anything.

### Default (Verbose) Mode

If you omit the leading colon (for example, `getopts 'vo:' opt`), `getopts` uses **default mode**:

- It prints a diagnostic message to standard error on its own.
- For both unknown options and missing arguments, `name` is set to `?`, and `OPTARG` is unset.

You can suppress those built-in diagnostic messages in default mode by setting the special `OPTERR` variable (which defaults to `1`) to `0`.
However, silent mode (leading `:`) is usually clearer because it distinguishes unknown options (`?`) from missing arguments (`:`) and always preserves the offending option letter in `OPTARG`.

## Bundled Options and Argument Attachment

`getopts` handles standard short-option styles automatically:

- **Bundled flags:** if `-v` and `-a` are both flags, `-va` is treated the same as `-v -a`.
- **Attached arguments:** `-ofile.txt` is treated the same as `-o file.txt`.
- **Bundled flag followed by an option with an argument:** `-vofile.txt` sets `-v` and gives `file.txt` as the argument to `-o`.

## Remaining Positional Arguments and Stopping Rules

`getopts` tracks its position with the `OPTIND` variable, which starts at `1` and points to the next argument to inspect.
After the loop completes, discard the parsed options with `shift`:

```bash
shift $((OPTIND - 1))
```

For example, if two option arguments were parsed, `OPTIND` is `3` (pointing at the third argument), so `shift $((3 - 1))` removes the first two arguments and leaves the rest in `$@`.

In bash, `getopts` follows these stopping rules:

- It stops at the special `--` marker, consuming `--` itself so everything after it remains in `$@`.
- It stops at the **first non-option argument** (any argument not starting with `-`, or the single argument `-`).

`getopts` does not reorder arguments.
Any flags placed after a positional argument are treated as positional arguments, not options.

## Using `getopts` in a Function

At the top level of a script, bash initializes `OPTIND` to `1`.
Inside a function, `OPTIND` and `OPTARG` are **still global** unless you declare them `local`.

Always declare `local OPTIND=1 OPTARG` (and your loop variable) inside functions that use `getopts`.
Otherwise:

- Calling the function once leaves `OPTIND` past the end of the function's arguments, so a second call will skip option parsing altogether.
- Calling the function from a script that also uses `getopts` will overwrite the outer script's `OPTIND` and `OPTARG`.

```bash
greet() {
    local OPTIND=1 OPTARG opt
    local loud=false
    local prefix="Hello"

    while getopts ':lp:' opt; do
        case "$opt" in
            l)
                loud=true
                ;;
            p)
                prefix="$OPTARG"
                ;;
            :)
                printf 'greet: option -%s requires an argument.\n' "$OPTARG" >&2
                return 1
                ;;
            \?)
                printf 'greet: unknown option -%s.\n' "$OPTARG" >&2
                return 1
                ;;
        esac
    done
    shift $((OPTIND - 1))

    local message="$prefix, $1!"
    if [[ $loud == true ]]; then
        printf '%s\n' "${message^^}"  # convert to uppercase
    else
        printf '%s\n' "$message"
    fi
}
```

Example usage:

```bash
greet Alice
# Hello, Alice!

greet -l -p Hi Alice
# HI, ALICE!
```

Initializing `OPTIND=1` makes the reset explicit and is safer across different shell settings and repeated calls.
Inside a function, prefer `return` over `exit` on invalid options so the caller remains in control.

## Adding Help Text

A `-h` option is almost universally used to print help or usage information, making your script much easier to discover and use.
A common pattern is to define a `usage` function using a heredoc.
When `-h` is passed, call `usage` to print the help message to standard output and exit with status `0`.
On invalid options, redirect that output to standard error and exit with a non-zero status:

```bash
#!/usr/bin/env bash

usage() {
    cat <<END_USAGE
Usage: ${0##*/} [-h] [-v] [-o FILE] [ARGS...]

Options:
  -h        Show this help message and exit
  -v        Enable verbose output
  -o FILE   Write output to FILE
END_USAGE
}

verbose=false
output=""

while getopts ':hvo:' opt; do
    case "$opt" in
        h)
            usage
            exit 0
            ;;
        v)
            verbose=true
            ;;
        o)
            output="$OPTARG"
            ;;
        :)
            printf 'Error: option -%s requires an argument.\n' "$OPTARG" >&2
            usage >&2
            exit 1
            ;;
        \?)
            printf 'Error: unknown option -%s.\n' "$OPTARG" >&2
            usage >&2
            exit 1
            ;;
    esac
done

# ... rest of script ...
```

`${0##*/}` expands to the script's filename without its leading directory path.

## Limitations

`getopts` only supports single-character short options (`-v`, `-f value`).
It does not natively support long options such as `--verbose` or `--output=file`.
If a script passes `--verbose` to `getopts`, it is treated as the `-` option followed by `v`, `e`, `r`, and so on, which typically triggers unknown-option errors.

~~~~exercism/advanced
If you need long options, the external **GNU `getopt`** command (from `util-linux`, distinct from the `getopts` builtin) supports `--long` options, optional arguments, and safe shell quoting.
The canonical reference for using it safely in bash is the [`getopt-example.bash`][getopt-example] script in `util-linux`.

Beware that other Unix-like systems ship older or faulty `getopt` implementations that lack long-option support or mishandle whitespace and special characters.
You can test for enhanced GNU `getopt` with the `-T` option, which prints nothing and returns exit status `4`:

```bash
getopt -T >/dev/null
if (( $? != 4 )); then
    printf 'Error: enhanced GNU getopt is required.\n' >&2
    exit 1
fi
```

[getopt-example]: https://github.com/util-linux/util-linux/blob/master/misc-utils/getopt-example.bash
~~~~
