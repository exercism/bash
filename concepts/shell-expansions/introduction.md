# Introduction to Shell Expansions

You type one line, but the command that runs may receive something quite different from what you typed.
`rm *.log` might hand `rm` a hundred filenames, and `cp "$file"{,.bak}` hands `cp` two.
Before bash runs a command, it rewrites the words of that command in a series of steps called _expansions_.

You have already met most of these expansions one at a time.
This concept puts them together: which ones there are, what order they happen in, and why that order matters.

The examples use this small function to show exactly which arguments a command receives.

```bash
# print the number of arguments, then each one inside angle brackets
show() {
    printf '%d:' "$#"
    printf '<%s>' "$@"
    echo
}

name="Ada Lovelace"
show Hello $name      # => 3:<Hello><Ada><Lovelace>
show Hello "$name"    # => 2:<Hello><Ada Lovelace>
```

In `printf`, `%d` prints a number and `%s` prints a string, with no automatic newline; the final `echo` ends the line.

## From a Line to a Command

The Bash Reference Manual describes the [shell's operation][operation] roughly like this.

1. Read a line of input.
2. Split it into words and operators (such as `|`, `;` and `>`), paying attention to quotes.
3. Group those into commands, such as a simple command, a pipeline or an `if` command.
4. Perform the expansions.
5. Perform any redirections.
6. Run the command.
7. Usually, wait for it to finish and collect its exit status.

The quotes are noticed in step 2, before anything is expanded.
Expansion happens later, just before each command runs, so a command sees the values that variables have at that moment.

A [simple command][simple-command] is a command name and its arguments, as opposed to something like an `if` command or a loop.
For a simple command, bash first sets aside any variable assignments and redirections.
They are dealt with separately, and are not passed to the command.
It expands the remaining words, and the first word of the result is the name of the command to run.
That is why a command name can come from a variable.

```bash
cmd="show"
$cmd one two    # => 2:<one><two>
```

## The Order of Expansions

The [expansions][expansions] happen in this order:

1. brace expansion
2. all of these together, working from left to right:
    * tilde expansion
    * parameter and variable expansion
    * arithmetic expansion
    * command substitution
    * process substitution
3. word splitting
4. filename expansion
5. quote removal

Only brace expansion, word splitting and filename expansion can turn one word into several.
The main exception is `"$@"`, which gives one word for each positional parameter.

## Brace Expansion

[Brace expansion][brace] generates words from a comma-separated list, or from a sequence written with `..`.

```bash
show file.{txt,md,sh}    # => 3:<file.txt><file.md><file.sh>
show {1..5}              # => 5:<1><2><3><4><5>
show {a..e}              # => 5:<a><b><c><d><e>
show {10..0..5}          # => 3:<10><5><0>
show {01..100}           # => 100:<001><002>...<099><100>
```

In a sequence, a third number sets the step size, and a leading zero pads every number to the same width.
Step sizes and zero padding need bash 4.1 or later to give the output shown.
The bash that comes with macOS is older.

Text attached to the braces is added to every word, and two sets of braces give every combination.

```bash
show {a,b}{1,2}    # => 4:<a1><a2><b1><b2>
```

An item in the list can be empty, which gives a short way to name a file and its backup.

```bash
echo cp notes.txt{,.bak}    # => cp notes.txt notes.txt.bak
```

This works with a variable too.
In `cp "$file"{,.bak}`, brace expansion first produces `"$file"` and `"$file".bak`, and then the variable is expanded in each word.

The braces must be unquoted, with no unquoted spaces inside them.
`{a, b}` is only two ordinary words: `{a,` and `b}`.

Braces look a bit like a glob pattern, but they are not one.
Brace expansion only builds text: it does not care whether any such files exist.

```bash
# in an empty directory
show {cat,dog}.txt    # => 2:<cat.txt><dog.txt>
show *.txt            # => 1:<*.txt>
```

The braces produced two names, but the glob pattern `*.txt` matched no files.
By default, a pattern that matches nothing is left as it is.

Because brace expansion happens first, variables do not have their values yet.
A sequence cannot use a variable as one of its ends.

```bash
n=3
show {1..$n}    # => 1:<{1..3}>
```

`{1..$n}` is not a valid sequence, so brace expansion leaves it alone.
Then `$n` is expanded as usual.

Use an arithmetic `for` loop for that: `for (( i = 1; i <= n; i++ ))`.

Braces stored in a variable stay as they are, because brace expansion is over by the time the variable is expanded.
To store the expanded values, use an array instead.

```bash
range={1..5}          # no brace expansion in a scalar assignment
echo $range           # => {1..5}
range=({1..5})        # brace expansion works in an array assignment
show "${range[@]}"    # => 5:<1><2><3><4><5>
```

## Tilde Expansion

An unquoted `~` at the start of a word is [replaced with a directory][tilde].

| Word     | Replaced by                                   |
| -------- | --------------------------------------------- |
| `~`      | your home directory, the value of `HOME`      |
| `~alice` | the home directory of the user `alice`        |
| `~+`     | the current directory, the value of `PWD`     |
| `~-`     | the previous directory, the value of `OLDPWD` |

```bash
HOME=/home/ada    # pretend this is our home directory
show ~/notes      # => 1:</home/ada/notes>
show "~/notes"    # => 1:<~/notes>
show a~b          # => 1:<a~b>
```

If there is no such user, or no previous directory, the word is left unchanged.

A quoted tilde is just a character.
When you need quotes, use `"$HOME/notes"` instead.

Tilde expansion also happens after the `=` of an assignment, and after each `:` in the value.

```bash
# with HOME=/home/ada, as above
dirs=~/bin:~/scripts
echo "$dirs"    # => /home/ada/bin:/home/ada/scripts
```

A tilde that comes out of a variable is not expanded, because tilde expansion only looks for a `~` that you wrote in the command.

```bash
dir='~/notes'
show $dir    # => 1:<~/notes>
```

## Variables, Arithmetic and Commands

This group is made of the expansions that start with `$`, plus process substitution.

| Expansion              | Example           | Where you met it                                                  |
| ---------------------- | ----------------- | ----------------------------------------------------------------- |
| parameter and variable | `${file%.txt}`    | [Variables][variables], [Parameter Expansion][parameter]          |
| arithmetic             | `$(( x + 1 ))`    | [Arithmetic][arithmetic]                                          |
| command substitution   | `$(date)`         | [Variables][variables], [I/O Continued][io-continued]             |
| process substitution   | `<(sort data)`    | [I/O Continued][io-continued]                                     |

Bash works through the words from left to right, performing these expansions as it meets them.
If one of them changes a variable, such as by an assignment inside `$(( ))`, later ones see the new value.
Command and process substitutions run in subshells, so their changes are lost.

```bash
x=1
show $x $(( x = 5 )) $x    # => 3:<1><5><5>
```

Here `$(( x = 5 ))` both assigns `5` to `x` and expands to `5`.

The value that comes out of a variable, a command or an arithmetic expansion is not searched again for `$`, braces or `~`: there they are only characters.
Word splitting and filename expansion, described next, do still apply to unquoted results.

```bash
price='$HOME ~ {a,b}'
show $price    # => 3:<$HOME><~><{a,b}>
```

## Word Splitting and Filename Expansion

As you saw in [Quoting][quoting], the results of _unquoted_ parameter expansions, command substitutions and arithmetic expansions are split into words.
The characters in `IFS` say where to split: by default, space, tab and newline.
Only the results of those three expansions are split like this.
The text you typed was already divided into words when bash read the line, and `IFS` does not affect that.

```bash
# the parentheses make a subshell, so the change to IFS stays inside it
(
    IFS=,
    list="a,b,c"
    show $list    # => 3:<a><b><c>
    show a,b,c    # => 1:<a,b,c>  (literal text, not an expansion)
)
```

An unquoted expansion that produces nothing disappears, while a quoted one remains as an empty argument.

```bash
empty=""
show a $empty b      # => 2:<a><b>
show a "$empty" b    # => 3:<a><><b>
```

Each word is then checked for unquoted glob characters `*`, `?` and `[`, and a pattern that matches is replaced with the matching filenames.

Because filename expansion comes after the variable is expanded, a pattern stored in a variable still works.

```bash
# in a directory containing only: a.txt b.txt
pattern="*.txt"
show "$pattern"    # => 1:<*.txt>
show $pattern      # => 2:<a.txt><b.txt>
```

## Quote Removal

Finally, bash [removes the quotes][quote-removal]: the quoting characters that you typed.
These are double quotes, single quotes and the backslash.
Outside quotes, a backslash quotes just the one character after it.
The command never sees any of them.
A quote mark that is itself quoted stays.

```bash
show "one two" 'three' New\ York    # => 3:<one two><three><New York>
show "it's"                         # => 1:<it's>
```

Quote characters that come _out of_ an expansion are not removed, and they do not group words either.

```bash
options='"hello world"'
show $options    # => 2:<"hello><world">
```

~~~~exercism/note
When a line does something unexpected, walk through the expansions in order.
Ask which step changed the word, and whether quoting would stop it.
~~~~

[operation]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Operation
[simple-command]: https://www.gnu.org/software/bash/manual/bash.html#Simple-Command-Expansion
[expansions]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Expansions
[brace]: https://www.gnu.org/software/bash/manual/bash.html#Brace-Expansion
[tilde]: https://www.gnu.org/software/bash/manual/bash.html#Tilde-Expansion
[quote-removal]: https://www.gnu.org/software/bash/manual/bash.html#Quote-Removal
[variables]: https://exercism.org/tracks/bash/concepts/variables
[parameter]: https://exercism.org/tracks/bash/concepts/parameter-expansion
[arithmetic]: https://exercism.org/tracks/bash/concepts/arithmetic
[io-continued]: https://exercism.org/tracks/bash/concepts/io-continued
[quoting]: https://exercism.org/tracks/bash/concepts/quoting
