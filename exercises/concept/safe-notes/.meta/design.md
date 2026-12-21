# Design

## Goal

The goal of this exercise is to practice individual options of the `set` builtin for file safety, globbing control, command tracing, positional parameter updates, option inspection, handling failing commands under `set -e`, and propagating pipeline failures with `set -o pipefail`.

## Learning objectives

- Use `set -C` (`noclobber`) to prevent `>` from overwriting existing files, and `>|` to intentionally override it.
- Use `set -f` (`noglob`) to disable filename expansion during intentional unquoted word splitting, and `set +f` to re-enable it.
- Use `set --` to prepend a value to `$1` and shift existing positional parameters down.
- Use `set -x` (`xtrace`) with a custom single-quoted `PS4` to trace a command to standard error, and `set +x` to stop tracing.
- Use `$-` to check whether a single-letter shell option is currently enabled, and disable it with `set +<opt>`.
- Use `set -e` (`errexit`) while explicitly handling expected non-zero exit statuses from external commands (for example, inside an `if` condition).
- Use `set -o pipefail` so a pipeline returns the last non-zero exit status instead of masking earlier failures.

## Out of scope

- "Strict mode" (`set -euo pipefail`) as an overall script template.
- Interactive-only options such as `set -o emacs`, `set -o vi`, `ignoreeof`, and `histexpand`.
- `set -v` (`verbose`), `set -n` (`noexec`), `set -a` (`allexport`), `set -o posix`, and `set -E` (`errtrace`).

## Concepts

The Concepts this exercise unlocks are:

- `set`

## Prerequisites

- `getopts`

## Testing note

Because Bats tests run the script as a black-box CLI, a student can pass some of these tests without actually using `set` (for example, checking whether a file exists before writing instead of enabling `set -C`, or handling non-zero exits without enabling `set -e`).
That is an inherent limitation of this style of testing.
