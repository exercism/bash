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

- the environment
    - shell variables vs environment variables (what the environment is and when it is used)
    - one-way parent-to-child inheritance (child processes receive a copy; contrast with `source`)
    - exporting and inspecting: `export`, `export -n`, `unset`, `env`, `printenv`, `declare -x`
    - per-command environment assignments (`VAR=value cmd`) and passing data without quoting gymnastics (for example, `awk` `ENVIRON`)
    - common environment variables (`PATH`, `HOME`, `PWD`, `IFS`, `LC_*`/`LANG`) and why to avoid ALLCAPS for user variables
    - `env -i` / `env -u` and `set -a` (`allexport`) for loading `KEY=value` files
    - subshells (inherit shell + environment variables) vs external commands (environment variables only)

- script-level concepts (third branch, starting from Functions and Option Parsing with getopts)

    - signals and `trap`
        - `EXIT` traps for cleanup (for example, `mktemp` files and restoring state)
        - signal traps (`INT`, `TERM`) and why cleanup should be deterministic and idempotent
        - pairing `trap` with `set` / early exits
        - `ERR` trap caveats (interactions with `set -e`, subshells, and command lists)
        - `set -E` vs `set -e` matrix (firing `ERR` traps inside functions with neither, `-e`, `-E`, and `-eE`)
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
       - `< <(printf '%s' "$str")` to avoid the extra trailing newline added by here-strings (`<<<`)
       - avoiding subshell variable-persistence pitfalls of pipelines (`echo ... | read` vs `< <(...)`)

- shell expansions ([Bash manual: Shell Expansions](https://glennj.github.io/gnu/bash/bashref.html#Shell-Expansions))
    - Shell Operation (3.1.1) and Simple Command Expansion (3.7.1)
    - exact order of expansions (and why order matters):
        1. brace expansion (`/path/to/{foo,bar,baz}.txt`, `{1..5}`) -- different from glob patterns; happens *before* parameter expansion, so `range={1..5}; echo $range` prints literal `{1..5}`
        2. tilde expansion (`~`, `~user`, `~+`, `~-`)
        3. parameter and variable expansion (builds on `variables`)
        4. command substitution (builds on `variables`)
        5. arithmetic expansion (builds on `arithmetic`)
        6. process substitution (`<(...)`, `>(...)`)
        7. word splitting (builds on `quoting`; see `advanced-word-splitting.md`)
        8. filename expansion / globbing (builds on `quoting`; see `advanced-filename-expansion.md` and `advanced-globbing.md`)
        9. quote removal
    - per-command environment assignments (`MY_VAR=... cmd`) to pass data without quoting gymnastics
    - where quoting is not required (assignment RHS, `case` word, here-string word, `[[ ... ]]` -- except RHS of `==`/`!=`/`=~`)
    - subtle expansion trap: `unset 'array[-1]'` (SC2184) because unquoted `[...]` is a valid glob pattern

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
            - non-ASCII and locale effects on POSIX character classes (for example, accented letters matching `[[:alpha:]]` in UTF-8 locales)
    - indirect variable syntax
        ```bash
        for ((i = 0; i < $#; i++)); do
            printf '%d\t%q\n' "$i" "${!i}"
        done
        ```

        and

        ```bash
        myfunc() {
            local varname=$1
            local tmp="${1}[@]"
            local copy=( "${!tmp}" )
            ...
        }
        myfunc "ary"
        ```

- regular expressions and `BASH_REMATCH`
    - `[[ str =~ regex ]]` (no `!~` operator; negate with `[[ ! str =~ regex ]]`)
    - quoting the right-hand side for literal vs regex matching
    - leftmost-longest matching and capture groups in `BASH_REMATCH`
    - glob patterns vs regular expressions (and when to prefer native patterns over regexes)
    - `shopt -s nocasematch` and integer validation patterns
    - iterative `while [[ ... =~ ... ]]` replacement as a workaround for missing non-greedy quantifiers

- reading input safely with `read`
    - `IFS= read -r line` to preserve leading/trailing whitespace and backslashes
    - missing trailing newline pitfall: `while IFS= read -r line || [[ -n $line ]]; do ...`
    - reading character-by-character verbatim: `IFS= read -d '' -r -n 1 char`
    - reading into an array with `read -r -a` as a safe alternative to unquoted word splitting / globbing
    - handling stdin vs a file argument with `[[ -t 0 ]]` and `exec 0< "$file"`

- formatted output with `printf`
    - why prefer `printf` over `echo`; always pass a format specifier (SC2059)
    - format reuse across multiple arguments
    - `printf -v var` to assign without spawning a subshell
    - `%q` and `${var@Q}` for shell-quoted output
    - `%u` for unsigned 64-bit integer output (for example, `2**64 - 1`)

- variable scoping, attributes, and `declare`
    - dynamic scoping (`local` variables visible to callee functions; bare assignment walks up the call stack)
    - `declare` / `local` attributes: `-r` (`readonly`), `-l` / `-u` (case conversion on assignment), `-g` (global from inside a function, safer than `eval`), `-p` (inspection)
    - avoiding ALLCAPS names for user variables (reserved by the shell)

- subshells, performance, and benchmarking
    - variable persistence pitfall: pipes (`echo ... | read`) vs here-strings (`<<<`)
    - performance cost of subshells in loops (for example, `( true )` vs `true`)
    - performance cost of repeated `${#string}` in loops; `while IFS= read -d '' -r -n 1` vs `${string:i:1}` indexing
    - benchmarking with `hyperfine`

- background processes
    - running commands asynchronously with `&`
    - tracking PIDs with `$!` and waiting with `wait` (exit statuses, `wait -n`, `wait -p` in Bash 5.1+)
    - job control basics (`set -m`, `jobs`, `fg`, `bg`, `disown`, `%1`, `Ctrl-Z` / `SIGTSTP`)
    - detaching from a terminal (`nohup`, redirecting stdin/stdout/stderr, `SIGHUP`)
    - pairing with `trap` to clean up background child processes on `EXIT` / `INT` / `TERM`
    - simple concurrency / bounded worker-pool patterns (vs `xargs -P` or GNU `parallel`)
    - testing note: always wait on or terminate child PIDs in Bats tests to avoid hangs and flaky timing
