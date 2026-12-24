# Instructions

You are building a small command-line helper script, `safe_notes.sh`, for managing plain-text notes and literal pattern lists without accidents.

Rather than enabling "strict mode" (`set -euo pipefail`), each subcommand uses a targeted `set` option for a specific job.

The script is invoked as:

```text
bash safe_notes.sh <command> [args...]
```

If no command or an unknown command is given, print an error message starting with `Error:` to standard error and exit with a non-zero status.

## 1. Protect notes from accidental overwrite

Implement two subcommands that both enable `noclobber` (`set -C`):

- `write FILE CONTENT`: write `CONTENT` (followed by a newline) to `FILE` using `>`.
  - If `FILE` does not exist, create it and exit with status `0` (printing nothing to standard output).
  - If `FILE` already exists, `>` must fail under `set -C`, leaving `FILE` unchanged and exiting with a non-zero status.
- `overwrite FILE CONTENT`: intentionally replace `FILE` with `CONTENT` (followed by a newline) using `>|`, even when `set -C` is active.
  - Create `FILE` if it does not exist, print nothing to standard output, and exit with status `0`.

```text
$ bash safe_notes.sh write note.txt "first draft"
$ cat note.txt
first draft

$ bash safe_notes.sh write note.txt "oops"
bash: note.txt: cannot overwrite existing file

$ bash safe_notes.sh overwrite note.txt "second draft"
$ cat note.txt
second draft
```

## 2. List literal glob patterns

Implement the `patterns` subcommand:

- `patterns TEXT`: split `TEXT` on whitespace and print each token on its own line **without** expanding filename patterns such as `*`, `?`, or `[...]`.

Temporarily disable filename expansion with `set -f`, iterate over the unquoted words of `TEXT`, and turn filename expansion back on afterward with `set +f`.

```text
$ bash safe_notes.sh patterns "*.txt file?.log [abc].md"
*.txt
file?.log
[abc].md
```

Even if files matching those patterns exist in the current directory, the output must keep the literal pattern text.

## 3. Prepend a header using positional parameters

Implement the `prepend` subcommand:

- `prepend HEADER [LINE...]`: use `set --` (covered in the advanced section of the introduction) to insert `NOTE: <HEADER>` as `$1` and shift any remaining `LINE` arguments down, then print each positional parameter on its own line.

```text
$ bash safe_notes.sh prepend "Shopping" milk eggs bread
NOTE: Shopping
milk
eggs
bread

$ bash safe_notes.sh prepend "Empty"
NOTE: Empty
```

## 4. Trace a command with `set -x`

Implement the `trace` subcommand:

- `trace LABEL VALUE`: set `PS4` to `'+ trace: '` (single-quoted), enable command tracing with `set -x`, run `printf` with the format `'%s=%s\n'` and the two arguments, and turn tracing off with `set +x`.

```text
$ bash safe_notes.sh trace status ok
+ trace: printf '%s=%s\n' status ok
status=ok
+ trace: set +x
```

Trace lines are written to standard error automatically by bash, while `status=ok` goes to standard output.

## 5. Check and disable active option flags

Implement the `disable` subcommand:

- `disable OPT`: check whether single-letter option `OPT` is currently enabled in `$-`.
  - If it is enabled, turn it off with `set "+$opt"` and print `disabled: <OPT>`.
  - If it is not enabled, print `already off: <OPT>`.

Support the single-letter options `C`, `e`, `f`, and `u`.
If an unsupported option is given, print `Error: unsupported option -<opt>` to standard error and exit with a non-zero status.

```text
$ bash safe_notes.sh disable f
already off: f

$ bash -f safe_notes.sh disable f
disabled: f

$ bash -C safe_notes.sh disable C
disabled: C
```

## 6. Handle failing commands under `set -e`

Implement the `check` subcommand:

- `check HELPER [ARG...]`: enable `set -e`, run `HELPER` once for each `ARG`, and print `ok: <ARG>` if it exits with status `0` or `fail: <ARG>` if it exits with a non-zero status.

The script must **keep processing** all remaining arguments even when `HELPER` fails, and exit with status `0` after checking them all.

```text
$ bash safe_notes.sh check ./check_note.sh good bad also-good
ok: good
fail: bad
ok: also-good
```

## 7. Propagate pipeline failures with `set -o pipefail`

Implement the `pipe` subcommand:

- `pipe FIRST SECOND`: enable `set -o pipefail`, run the pipeline `"$first" | "$second"`, and exit with the pipeline's exit status.

Under `set -o pipefail`, the exit status is `0` only if both commands succeed; otherwise it is the **last non-zero** exit status in the pipeline.

```text
$ bash safe_notes.sh pipe ./exit_2.sh ./exit_0.sh
# exits with status 2

$ bash safe_notes.sh pipe ./exit_3.sh ./exit_1.sh
# exits with status 1
```
