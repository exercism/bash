# Instructions

You are building a command-line helper script, `coffee_order.sh`, for a busy café.
Baristas want to pass short options instead of remembering a rigid order of positional arguments.

All five tasks belong to the same script.
Use the `getopts` builtin to parse short options in silent mode.

Unless an option triggers an error or help output, the script prints a single line:

```text
Order: <temp> <caff> <size> <drink>
```

Or, when milk is specified:

```text
Order: <temp> <caff> <size> <drink> with <milk> milk
```

The defaults are:

- temperature: `hot`
- caffeine: `regular`
- size: `medium`
- milk: none (omit `with <milk> milk`)
- drink: `coffee`

## 1. Parse drink flags

Support two boolean flags that take no arguments:

- `-i` makes the drink `iced`.
- `-d` makes the drink `decaf`.

Flags may be passed separately (`-i -d`) or bundled together (`-id`).

```text
$ bash coffee_order.sh
Order: hot regular medium coffee

$ bash coffee_order.sh -i
Order: iced regular medium coffee

$ bash coffee_order.sh -d
Order: hot decaf medium coffee

$ bash coffee_order.sh -id
Order: iced decaf medium coffee
```

## 2. Parse options with arguments

Support two options that each require an argument:

- `-s SIZE` sets the cup size.
- `-m MILK` adds milk of the specified type.

Arguments may be separated by whitespace (`-s large`), attached directly (`-ssmall`), or follow a bundled flag (`-imoat`).
Option arguments may contain spaces when quoted.

```text
$ bash coffee_order.sh -s large
Order: hot regular large coffee

$ bash coffee_order.sh -s small -m oat
Order: hot regular small coffee with oat milk

$ bash coffee_order.sh -imoat
Order: iced regular medium coffee with oat milk

$ bash coffee_order.sh -m "brown sugar oat"
Order: hot regular medium coffee with brown sugar oat milk
```

## 3. Handle remaining positional arguments and `--`

After option parsing finishes, any remaining positional arguments form the drink name, joined with spaces.
If no positional arguments remain, default the drink name to `coffee`.

Standard `getopts` stopping rules must apply:

- `--` stops option parsing so a drink name can begin with `-`.
- The first non-option argument stops option parsing so later flags are kept as part of the drink name.

```text
$ bash coffee_order.sh -i latte
Order: iced regular medium latte

$ bash coffee_order.sh -s large -m almond flat white
Order: hot regular large flat white with almond milk

$ bash coffee_order.sh -d -- -special latte
Order: hot decaf medium -special latte

$ bash coffee_order.sh espresso -i
Order: hot regular medium espresso -i
```

## 4. Handle invalid options and missing arguments

Put `getopts` into silent mode so your script controls error reporting:

- For an unknown option (for example, `-z`), print `Error: unknown option -<opt>` to standard error and exit with a non-zero status.
- For a missing option argument (for example, `-s` or `-m` with no value), print `Error: option -<opt> requires an argument` to standard error and exit with a non-zero status.

```text
$ bash coffee_order.sh -z
Error: unknown option -z

$ bash coffee_order.sh -s
Error: option -s requires an argument
```

## 5. Add a help option

Support `-h` to print the following usage text to standard output and exit with status `0`:

```text
Usage: coffee_order.sh [-h] [-i] [-d] [-s SIZE] [-m MILK] [--] [DRINK...]

Options:
  -h        Show this help message and exit
  -i        Make the drink iced
  -d        Use decaf coffee
  -s SIZE   Set the cup size (default: medium)
  -m MILK   Add milk of the specified type
```

Passing `-h` should print this help text and exit `0` even if other valid options precede it.
Using `$0` in the `Usage:` line matches `coffee_order.sh` when the script is run as `bash coffee_order.sh -h`.
On invalid options or missing arguments, you may also print the usage text to standard error after the error line.
