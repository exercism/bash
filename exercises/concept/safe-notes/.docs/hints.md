# Hints

## General

- Use a `case "$command" in ... esac` statement after saving and shifting off the subcommand (`$1`).
- Remember that `set` uses `-` to turn an option **on** and `+` to turn it **off**.
- See [The Set Builtin][set-builtin] in the GNU Bash Reference Manual for details on every option.

## 1. Protect notes from accidental overwrite

- Run `set -C` before redirecting with `>` in `write` so bash refuses to overwrite an existing regular file.
- In `overwrite`, keep `set -C` enabled and use the `>|` operator to intentionally force the overwrite.
- `printf` with `'%s\n'` writes the content followed by a single newline without interpreting backslash escapes or leading dashes.

## 2. List literal glob patterns

- Run `set -f` before looping over an unquoted variable so bash splits on whitespace without performing filename expansion (globbing).
- Remember to turn globbing back on with `set +f` after the loop finishes.
- Quote each printed token with `printf '%s\n'` inside the loop.

## 3. Prepend a header using positional parameters

- Inside a helper function, after calling `shift` to remove the subcommand and header, use `set --` to place the formatted header before `"$@"`.
- Loop over `"$@"` to print each positional parameter on its own line.

## 4. Trace a command with `set -x`

- Assign `PS4` using single quotes so bash does not expand anything prematurely at assignment time.
- Wrap only the `printf` command between `set -x` and `set +x`.

## 5. Check and disable active option flags

- Validate `OPT` with a `case` statement allowing `C`, `e`, `f`, and `u`.
- Check whether `OPT` is present in `$-` using a pattern match inside `[[ ... == ... ]]`.
- When it is enabled, turn it off with `set` using `+` and print `disabled: <OPT>`.

## 6. Handle failing commands under `set -e`

- Enable `set -e` before looping over the arguments after `HELPER`.
- Use the helper command directly as the condition of an `if` statement so a non-zero exit status does not trigger `set -e`, letting you handle both outcomes and keep looping.
- Quote both `"$helper"` and `"$arg"` when invoking the helper script.

## 7. Propagate pipeline failures with `set -o pipefail`

- Enable `set -o pipefail` before running `"$first" | "$second"`.
- A function returns the exit status of the last command it executes, so running the pipeline as the last statement in the function passes its exit status straight back to the script.

[set-builtin]: https://www.gnu.org/software/bash/manual/html_node/The-Set-Builtin.html
