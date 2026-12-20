# Bash concepts

The [plan](http://forum.exercism.org/t/bash-syllabus-planning/11952)

## Concept Flow:

```mermaid
erDiagram
"Commands and Arguments" ||--|| Variables : ""
Variables ||--|| "The Importance of Quoting" : ""
"The Importance of Quoting" ||--|| Conditionals : ""
"The Importance of Quoting" ||--|| "Pipelines and Command Lists" : ""
Conditionals ||--|| Looping : ""
Conditionals ||--|| Arithmetic : ""
"Pipelines and Command Lists" ||--|| Redirection : ""
Looping ||--|| Arrays : ""
Looping ||--|| Functions : ""
Arithmetic ||--|| Functions : ""
Redirection ||--|| "Here Documents" : ""
Arrays ||--|| "More about Arrays" : ""
Arrays ||--|| "Associative Arrays" : ""
Functions ||--|| "Option Parsing with getopts" : ""
"Here Documents" ||--|| "Option Parsing with getopts" : ""
"Option Parsing with getopts" ||--|| "set and Strict Mode" : ""
"set and Strict Mode" ||..|| "Signals and trap" : TODO
"set and Strict Mode" ||..|| "Sourcing and Libraries" : TODO
```

1. Basic syntax: commands and arguments

    - separated by whitespace
    - commands can be external, builtin, keywords, functions, aliases
    - arguments can contain whitespace if quoted
    - a cautionary note: `[` is a command, and it needs space before its arguments
        - "We will see much more about `[` in later lessons."
    - scripts, shebang, no aliases
    - positional parameters

2. variables and expansions

    - variable assignment
        - no spaces around `=`
    - command substitution to capture command output
    - parameter expansions
        - don't need to go into exhausive list, but the essentials
        - default value `${var:-default}`
        - pattern replacement `${var//pattern/replacement}`
        - "trimming"    `${var%.*}` `${var##*/}`
    - `$@` and `$*`

3. quoting

    - to discuss the importance of quoting
    - types of quoting
    - word splitting and filename expansion
    - basic shell patterns: `*`, `?`, `[...]`
    - `set -f`

4. conditionals

    - truthiness
    - `[` versus `test` versus `[[`
    - if COND_COMMANDS; then COMMANDS; elif COND_COMMANDS; then COMMANDS; else COMMANDS; fi
        - how `COND_COMMANDS` doesn't need `[` at all
    - case

5. loops
    - while, until
    - for elem in elements ...
    - arithmetic for

6. pipelines and command lists
    - boolean operators `&&` `||`
    - how `A && B || C` != `if A; then B; else C; fi`

7. functions

8. arrays
    - numeric (indexed) arrays
    - iteration

9. arithmetic

10. more about arrays

    - concatenate to a string with `"${ary[*]}"`
        - IFS
    - how positional parameters are "array-like"
    - passing an array to a function
        - by value
            ```bash
            myfunc() {
                local copy=("$@")
                ...
            }
            myfunc "${ary[@]}"
            ```
        - namerefs
            ```bash
            myfunc() {
                local -n ref=$1
                ...
            }
            myfunc "ary"
            ```
    - sublist syntax `${ary[@]:offset:length}`

11. associative arrays

    - `declare -A` (required; `local -A` in a function)
    - initializing key-value pairs (`([k]=v ...)`)
    - unordered keys
    - checking keys (`[[ -v map[$key] ]]`) and removing keys (`unset 'map[$key]'`)
    - counting (`"${#map[@]}"`) and iterating keys (`"${!map[@]}"`)

12. Redirection
   - file descriptors, stdin, stdout, stderr
   - redirection

13. Here Documents
   - here-docs and here-strings

14. Option Parsing with getopts

    - optstring syntax: flags vs options requiring arguments (`:`)
    - silent error reporting (leading `:`), `?` and `:` handling, `OPTARG`
    - remaining positional arguments with `shift $((OPTIND - 1))` and `--`
    - using `getopts` in a function with `local OPTIND=1 OPTARG`

15. `set` and Strict Mode

    - `-opt` versus `+opt`, `-o` named options, `$-` variable
    - debugging with `-x` and `-v`
    - disabling globbing with `-f`
    - protecting files from overwrite with `-C` (`noclobber`) and `>|`
    - pros and cons of `set -e`, `set -u`, `set -o pipefail`
    - ShellCheck
    - interactive line editing (`emacs` and `vi`)
    - other popular options (`-n`, `-a`, `ignoreeof`, `posix`, `-E`, `-H`)
    - positional parameters with `set --`

## More Concepts to Add

- script-level concepts (third branch, starting from Functions and Option Parsing with getopts)

    - signals and `trap`
        - `EXIT` traps for cleanup (for example, `mktemp` files and restoring state)
        - signal traps (`INT`, `TERM`) and why cleanup should be deterministic and idempotent
        - pairing `trap` with `set` / early exits
        - `ERR` trap caveats (interactions with `set -e`, subshells, and command lists)
        - testing note: keep Bats tests focused on `EXIT` traps to avoid flaky signal timing

    - `source` and building libraries
        - `source` (`.`) vs executing a script in a subprocess
        - `BASH_SOURCE[0]` vs `$0` for resolving paths relative to the library
        - library conventions: `return` instead of `exit`, no top-level side effects, avoid changing caller shell options (`set -e`/`-u`)
        - include guards and avoiding accidental re-sourcing issues
        - structuring reusable scripts with sourced helpers (and testing them with Bats)

- I/O continued
   - command substitution
        - capturing stdout and stderr
        - capturing stdout and stderr **into separate variables**
            ```bash
            eval "$(
                {                               # 1. fd 3 is opened here, pointing to outer $(...) stdout
                    err=$(
                        {                       # 2. fd 1 is now err=$(...) stdout; fd 2 points to it too
                            out=$(cmd)          # 3. fd 1 is now out=$(...) stdout; fd 2 still goes to err
                            rc=$?
                            declare -p out rc >&3   # 4. writes directly to outer $(...) stdout
                        } 2>&1
                    )
                    declare -p err              # 5. also writes to outer $(...) stdout
                } 3>&1                          # 6. fd 3 is automatically closed here
            )"
            ```
            - `{ ... } 3>&1` opens fd 3 scoped to that block (instead of leaving it open like `exec 3>&1`)
            - caveats: `$(...)` strips trailing newlines and cannot store NUL bytes; `declare` inside a function creates local variables (unless `-g` is passed); close fd 3 for `cmd` (`3>&-`) if it might collide; writing to temp files (`mktemp` + `trap`) is less performant, but much easier to understand in real scripts
   - process substitutions

- brace expansions and how it's different from patterns `/path/to/{foo,bar,baz}.txt`

- advanced topics expanding on previous topics (see the "advanced-*.md" files):
    - word splitting
        - `set -f`
        - manipulating `IFS`
    - filename expansion
        - [extended patterns](https://www.gnu.org/software/bash/manual/bash.html#Pattern-Matching)
    - globbing
        - `shopt` options:
            - `nullglob` -- unmatched patterns expand to nothing
            - `failglob` -- unmatched patterns cause an error
            - `dotglob` -- include dotfiles (leading `.`)
            - `extglob` -- extended pattern matching (`?(...)`, `*(...)`, `+(...)`, `@(...)`, `!(...)`)
            - `globstar` -- recursive matching with `**`
            - `nocaseglob` -- case-insensitive matching
            - `globasciiranges` -- C locale ordering for bracket ranges like `[a-z]`
            - `globskipdots` -- skip `.` and `..` (Bash 5.2+)
    - indirect variable syntax
        ```bash
        myfunc() {
            local varname=$1
            local tmp="${1}[@]"
            local copy=( "${!tmp}" )
            ...
        }
        myfunc "ary"
        ```
