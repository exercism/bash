# Introduction

## set and Strict Mode

By default, bash is very permissive.
If a command fails inside a script, bash keeps running the next line anyway.
If you misspell a variable name, bash silently expands the reference to an empty string.
If you redirect output to a file that already exists, bash overwrites it without warning.
And when a script misbehaves, bash does not show you which commands it actually ran.

The `set` builtin lets you change these shell behaviors.
With it, you can trace scripts while debugging, protect files from accidental overwrites, catch common bugs earlier, and even customize how your interactive command line behaves.

### Enabling, Disabling, and Inspecting Options

`set` uses a counterintuitive sign convention:

- `-` turns an option **on** (for example, `set -x`).
- `+` turns an option **off** (for example, `set +x`).

It helps to think of `-` as passing a flag to activate a setting, and `+` as passing the opposite to deactivate it.

You can combine multiple single-letter flags together:

```bash
set -eu    # same as: set -e; set -u
```

Long option names are passed with `-o` (on) and `+o` (off):

```bash
set -o xtrace    # same as: set -x
set +o xtrace    # same as: set +x
```

Some options, such as `pipefail`, `emacs`, and `vi`, do not have single-letter equivalents and must be used with `-o`.

To see what is currently turned on:

- The special variable `$-` holds the letters of all currently enabled single-letter options.
- Running `set -o` with no option name prints every named option along with `on` or `off`.
- Running `set` with no arguments at all prints all shell variables and functions.

```bash
echo "$-"
# hB    (your exact letters may vary; notice x is absent)

set -x
echo "$-"
# + echo hxB    (trace line from -x, covered below)
# hxB
set +x
```

You can also pass these flags directly when starting bash, which is handy for debugging a script without editing it:

```bash
bash -x myscript.sh
```

### "Strict Mode": `-e`, `-u`, and `-o pipefail`

A very common line near the top of bash scripts is:

```bash
set -euo pipefail
```

This combination is widely known as [unofficial bash strict mode][strict-mode].
Each option addresses a different class of silent failure, and each comes with tradeoffs.

~~~~exercism/note
Before the details, a note on the author's own view.

I think that each component of "strict mode" has more drawbacks than benefits.
The drawbacks are listed below.
I don't use the strict mode settings.

In my opinion, consistent use of [ShellCheck][shellcheck] is a much more robust way to find errors using static analysis, before your code is actually executed.

After the strict mode breakdown below, the rest of this document covers techniques I do use regularly.

[shellcheck]: https://www.shellcheck.net
~~~~

#### `-e` (`errexit`): Exit on Error

`set -e` tells bash to exit immediately if a command returns a non-zero exit status.

- **Pros:** catches unexpected failures right away instead of continuing with broken or missing state.
- **Cons:** bash only sees exit codes, not intent.
  Some commands return non-zero for normal, non-fatal outcomes (for example, `grep` returns `1` when it finds no matching lines).
  To prevent unwanted exits, bash has a complex set of exceptions where `-e` is ignored:
  - commands used as the condition of `if`, `while`, or `until`
  - commands followed by `&&` or `||` (except the last command in the list)
  - commands negated with `!`
  - every command in a pipeline except the last (unless `pipefail` is also set)

In addition, standalone arithmetic commands like `(( x++ ))` exit with a non-zero status when the expression evaluates to `0`, which terminates the script under `set -e`.
This happens when `x` starts at `0`, because post-increment evaluates to the old value before incrementing.

When a command is allowed to fail under `set -e`, you can handle it explicitly with `|| true` or an `if` statement:

```bash
set -e
grep -q "needle" haystack.txt || true    # -q: quiet, only set exit status
```

For a thorough breakdown of why `-e` behaves unexpectedly in edge cases, including how its behavior differs between bash versions, see [BashFAQ/105][bashfaq-105].

#### `-u` (`nounset`): Error on Unset Variables

`set -u` treats references to unset variables as an error instead of expanding them to an empty string.

```bash
set -u
output="report.txt"
printf 'Saving to %s\n' "$ouput"
# bash: ouput: unbound variable
```

- **Pros:** catches misspelled variable names and missing arguments immediately.
- **Cons:** any intentionally optional variable must use a parameter expansion with a default value, such as `${var:-}` or `${1:-default}`, to avoid triggering an error.

#### `-o pipefail`: Fail on Any Pipeline Error

Normally, the exit status of a pipeline is the exit status of its **last** command.
With `set -o pipefail`, a pipeline's exit status is the exit status of the **last non-zero** command in the pipeline (or `0` if every command succeeded).

```bash
false | cat
echo $?
# 0

set -o pipefail
false | cat
echo $?
# 1
```

- **Pros:** prevents silent failures in earlier pipeline stages from being masked by a succeeding final stage.
- **Cons:** a downstream command that stops reading early (such as `head -n 1` reading just one line from `yes`, which prints `y` forever) closes the pipe.
  The upstream command then exits with a broken-pipe error (status `141`), making the whole pipeline report failure even though it worked as intended.

~~~~exercism/advanced
Bash also records the exit status of every command in the most recent pipeline in the `PIPESTATUS` array (covered in the `Arrays` concept), whether or not `pipefail` is set.
This lets you see exactly which stage failed, and decide which failures matter, instead of relying on a single combined status.
Copy the array right away, because the next command overwrites it:

```bash
false | true | false
statuses=("${PIPESTATUS[@]}")
declare -p statuses
# declare -a statuses=([0]="1" [1]="0" [2]="1")
```
~~~~

#### Explicit Error Handling and ShellCheck

`set -euo pipefail` is helpful when you understand its rules, but it is not a replacement for explicit error handling.
For critical steps, checking failures directly is often clearer and more predictable:

```bash
if ! cd "$target_dir"; then
    printf 'Error: cannot enter %s\n' "$target_dir" >&2
    exit 1
fi
```

Run [ShellCheck][shellcheck] on your scripts, whether or not you use strict mode.
It catches many subtle mistakes -- such as typos, missing quotes, and `set -e` pitfalls -- before you even execute the script.

### Debugging with `-x` (`xtrace`)

When a script produces surprising output, `set -x` helps you see what bash is doing.

`set -x` prints each command and its arguments **after** variable and filename expansions, right before executing it.
Each traced line starts with the value of `PS4` (which defaults to `+ `).

```bash
name="Alice"

set -x
printf 'Hello, %s!\n' "$name"
set +x
```

Output (trace lines go to standard error):

```text
+ printf 'Hello, %s!\n' Alice
Hello, Alice!
+ set +x
```

You can customize `PS4` to include line numbers while tracing (continuing from the previous example):

```bash
# $LINENO expands to the current line number
PS4='+ $LINENO: '
set -x
printf 'Hello, %s!\n' "$name"
# + 4: printf 'Hello, %s!\n' Alice   (line number will vary)
set +x
```

Use **single quotes** around `PS4` so `$LINENO` is expanded each time a command is traced; double quotes would expand it once when `PS4` is assigned and repeat the same line number everywhere.

Wrapping only the suspicious section with `set -x` and `set +x` keeps the output focused instead of flooding your terminal.

### Disabling Globbing with `-f`

With `set -f` (`noglob`), bash disables filename expansion (globbing).
Pattern characters such as `*`, `?`, and `[...]` are treated as literal characters even when unquoted.

```bash
set -f
echo *.txt
# *.txt

set +f
```

In most scripts, quoting variables and patterns (`"*.txt"`) already prevents globbing and is the preferred habit.
`set -f` is useful when quoting is impractical, such as when you deliberately want unquoted word splitting on a string that happens to contain `*` or `?`.

### Protecting Files with `-C`

With `set -C` (`noclobber`), bash refuses to overwrite an existing regular file with output redirection (`>`).
Special files like `/dev/null` can still be written to.

```bash
echo "important data" > notes.txt

set -C
echo "oops" > notes.txt
# bash: notes.txt: cannot overwrite existing file
```

If you really do want to overwrite an existing file while `noclobber` is enabled, use the `>|` operator:

```bash
echo "replacement" >| notes.txt
```

Many users put `set -o noclobber` in their shell startup file (`~/.bashrc`) as a safety net against accidental typos.

### Others

Here are some other `set` options you might encounter:

| Short | Long (`-o`) | Purpose |
| ----- | ----------- | ------- |
| `-n` | `noexec` | Read commands and check for syntax errors without executing them (`bash -n script.sh`). |
| `-a` | `allexport` | Automatically mark every created or modified variable for export to child processes; handy when loading a file of `KEY=value` settings (turn it off afterward with `set +a`). |
| (none) | `emacs` | Interactive command-line editing with Emacs-style shortcuts such as `Ctrl-a` (start of line), `Ctrl-e` (end of line), and `Ctrl-r` (reverse history search); this is the default. |
| (none) | `vi` | Interactive command-line editing with modal vi-style keys: press `Esc` for command mode (`h`, `j`, `k`, `l` to navigate, `/` to search history) and `i` to return to insert mode. |
| (none) | `ignoreeof` | Prevent `Ctrl-D` (end of file) from accidentally closing an interactive shell. |
| (none) | `posix` | Adjust bash behavior to match the POSIX standard where its defaults differ. |
| `-v` | `verbose` | Print shell input lines as they are read, before any expansions; unlike `-x`, this shows comments and the raw source text (combine as `set -vx` to see both). |
| `-E` | `errtrace` | Inherit error-handling traps inside shell functions and subshells (covered in the later `trap` concept). |
| `-H` | `histexpand` | Enable `!`-style history expansion (on by default in interactive shells; turn off with `set +H` if literal `!` characters get in the way, such as echoing `"hello!"` inside double quotes). |

Because `emacs` and `vi` affect interactive typing, they belong in your interactive shell startup file (`~/.bashrc`) rather than inside scripts.

~~~~exercism/advanced
`set` can also replace the current positional parameters (`$1`, `$2`, ...).
Using `--` tells `set` to stop parsing options and assign the remaining arguments to the positional parameters:

```bash
set -- apple banana cherry
echo "$2"
# banana
```

In general, arrays (covered in the `Arrays` concept) are preferable to manipulating positional parameters directly, since named arrays are easier to read and maintain.
Still, `set --` can be handy for quick adjustments such as inserting a new value to become `$1` and shifting the existing arguments down:

```bash
set -- "first" "$@"
```

A single `-` (instead of `--`) additionally turns off `-x` and `-v` before assigning the remaining arguments.
This is easy to miss if you have not seen it before, so `--` is usually the clearer choice.
~~~~

[strict-mode]: http://redsymbol.net/articles/unofficial-bash-strict-mode/
[bashfaq-105]: https://mywiki.wooledge.org/BashFAQ/105
[shellcheck]: https://www.shellcheck.net
