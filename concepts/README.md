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
Conditionals ||--|| "Parameter Expansion" : ""
"Pipelines and Command Lists" ||--|| Redirection : ""
Looping ||--|| Arrays : ""
Looping ||--|| Functions : ""
Arithmetic ||--|| Functions : ""
Arrays ||--|| "Associative Arrays" : ""
Arrays ||--|| "More about Arrays" : ""
Functions ||--|| "More about Arrays" : ""
Redirection ||--|| "Here Documents" : ""
"Here Documents" ||--|| "I/O Continued" : ""
Functions ||--|| "I/O Continued" : ""
"I/O Continued" ||--|| "The Environment" : ""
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
    - reading into an array with `read -r -a` as a safe alternative to unquoted word splitting / globbing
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

16. I/O Continued

    - command substitution: trailing newlines, subshells, exit status, `$(< file)`
    - capturing stderr, and using files to capture stdout and stderr separately
    - process substitution: `<(...)` and `>(...)`
    - `< <(...)` to keep variables set in a loop
    - avoiding the newline added by `<<<`

17. Parameter Expansion

    - length (`${#var}`) and substrings (`${var:offset:length}`)
    - removing a prefix or suffix (`#`, `##`, `%`, `%%`)
    - search and replace (`/`, `//`, `/#`, `/%`)
    - quoting a pattern to match it literally
    - default values (`:-`, `:=`, `:?`, `:+`, and without the colon)
    - changing case (`^`, `^^`, `,`, `,,`)

18. The Environment

    - shell variables and environment variables, `export`, `unset`
    - one-way inheritance, and `source`
    - subshells compared with child processes
    - per-command assignments
    - `env`, `printenv`, common variables such as `PATH`

## More Concepts to Add

- script-level concepts (third branch, starting from Functions and Option Parsing with getopts)

    - signals and `trap`
        - `EXIT` traps for cleanup (for example, `mktemp` files and restoring state)
        - signal traps (`INT`, `TERM`) and why cleanup should be deterministic and idempotent
        - pairing `trap` with `set` / early exits
        - `ERR` trap caveats (interactions with `set -e`, subshells, and command lists)
        - `set -E` vs `set -e` matrix (firing `ERR` traps inside functions with neither, `-e`, `-E`, and `-eE`)
        - testing note: keep Bats tests focused on `EXIT` traps to avoid flaky signal timing
        - replacing the shell with `exec command`, for example `exec some_program "$@"` in a wrapper script (an `EXIT` trap does not run)

    - `source` and building libraries
        - `source` (`.`) vs executing a script in a subprocess
        - `BASH_SOURCE[0]` vs `$0` for resolving paths relative to the library
        - library conventions: `return` instead of `exit`, no top-level side effects, avoid changing caller shell options (`set -e`/`-u`)
        - include guards and avoiding accidental re-sourcing issues
        - structuring reusable scripts with sourced helpers (and testing them with Bats)

- file descriptors (builds on `redirection`)
    - permanent redirections with `exec`, for example `exec > log` and `exec 2>&1`
    - saving and restoring a stream (`exec 3>&1`, then `exec 1>&3 3>&-`)
    - letting bash choose a descriptor with `exec {fd}> file` (Bash 4.1+)
    - reading from a descriptor with `read -u`, and closing with `>&-`
    - handling stdin vs a file argument with `[[ -t 0 ]]` and `exec 0< "$file"`

- shell expansions ([Bash manual: Shell Expansions](https://glennj.github.io/gnu/bash/bashref.html#Shell-Expansions))
    - Shell Operation (3.1.1) and Simple Command Expansion (3.7.1)
    - exact order of expansions (and why order matters):
        1. brace expansion (`/path/to/{foo,bar,baz}.txt`, `{1..5}`) -- different from glob patterns; happens *before* parameter expansion, so `range={1..5}; echo $range` prints literal `{1..5}`
        2. tilde expansion (`~`, `~user`, `~+`, `~-`)
        3. parameter and variable expansion (builds on `variables`)
        4. command substitution (builds on `variables`)
        5. arithmetic expansion (builds on `arithmetic`)
        6. process substitution (`<(...)`, `>(...)`)
        7. word splitting (builds on `quoting`)
        8. filename expansion / globbing (requires "advanced globbing")
        9. quote removal
    - per-command environment assignments (`MY_VAR=... cmd`) to pass data without quoting gymnastics
    - where quoting is not required (assignment RHS, `case` word, here-string word, `[[ ... ]]` -- except RHS of `==`/`!=`/`=~`)
    - subtle expansion trap: `unset 'array[-1]'` (SC2184) because unquoted `[...]` is a valid glob pattern

- locale
    - what a locale is, and the `LANG`, `LC_*` and `LC_ALL` variables (which one takes precedence)
    - characters versus bytes in `${#var}` and `${var:offset:length}` (builds on `parameter-expansion`)
    - collation: sort order in `sort`, `[[ a < b ]]` and filename expansion
    - locale effects on bracket ranges like `[a-z]` and on classes like `[[:alpha:]]`
    - case conversion of non-ASCII characters
    - number and date formats (for example, `printf` decimal points and `date` output)
    - `LC_ALL=C` for predictable output in scripts, and listing locales with `locale -a`

- advanced globbing
    - character sets
        - negated
        - handling of literal `]` and `-`
        - multiple ranges
    - character classes
    - effect of locale
    - extended patterns (overlap with regular expressions?)
    - `shopt` options:
        - `nullglob` -- unmatched patterns expand to nothing
            - The default behaviour is to leave the pattern in place as a literal string.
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
        - [extended patterns](https://www.gnu.org/software/bash/manual/bash.html#Pattern-Matching)
        - regex vs glob: `.` -> `?`; `.*` -> `*`; `.+` -> `?*`
    - `shopt -s nocasematch` and integer validation patterns
    - optionally: iterative `while [[ ... =~ ... ]]` replacement as a workaround for missing non-greedy quantifiers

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

- coprocesses (`coproc`)
    - running a command asynchronously with a two-way pipe (stdin and stdout connected to the shell)
    - named vs default `COPROC`, file descriptor array (`NAME[0]` for reading, `NAME[1]` for writing), and `NAME_PID`
    - interleaving writes and reads while the coprocess stays running (for example, keeping `bc` alive)
    - closing the write FD (`exec {NAME[1]}>&-`) to send EOF, then waiting on `NAME_PID`
    - caveats: output buffering (for example, `stdbuf -oL`), pipe-buffer deadlocks, and the warning when running multiple coprocs at once
    - `NAME` undergoes word expansion in Bash 5.0+
