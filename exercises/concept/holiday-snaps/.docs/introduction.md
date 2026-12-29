# Introduction

## Parameter Expansion

_Parameter expansion_ is what happens when bash replaces `$name` with a value.
Written with braces, `${name...}`, it can also change the value on the way out.

Imagine you have a variable holding a filename, such as `/home/alice/report.txt`, and you only want the base name, `report.txt`.
Or maybe you want to swap `.txt` for `.bak` to make a backup.
Maybe you want to use a default value when a script is given no argument.
You could reach for another program to modify the string, but bash can do all of this itself as part of parameter expansion.

Some of these may look familiar from the [Variables][variables] section.

```bash
file=/home/alice/report.txt
echo "${file}"                 # => /home/alice/report.txt
echo "${file%.txt}.bak"        # => /home/alice/report.bak
echo "${file##*/}"             # => report.txt
echo "$file"                   # => /home/alice/report.txt
```

Most parameter expansions leave the variable itself untouched.
They only affect what the expansion produces.
To keep the result, assign it to a variable.

Most of these forms also work on positional parameters, such as `${1%.txt}`.

### Length

`${#name}` is the number of characters in the value.
This is different from `$#`, the number of arguments.

```bash
word="hello"
echo "${#word}"                # => 5
```

~~~~exercism/advanced
What counts as a character depends on your _locale_, the language settings of your system.
In a UTF-8 locale, `é` is one character.
In the `C` locale, bash counts bytes, and `é` takes two of them.

```bash
word="héllo"
echo "${#word}"                # => 5 in a UTF-8 locale, 6 in the C locale
```

Some symbols that look like one character, such as a flag emoji, are really several characters joined together, and each one is counted.
Substring expansion counts in the same way.
~~~~

### Substrings

`${name:offset:length}` takes `length` characters from the value stored in `name`, starting at position `offset`.
The first character is at position 0.
Without a length, you get everything to the end.

```bash
word="abcdefgh"
echo "${word:2:3}"             # => cde
echo "${word:5}"               # => fgh
```

A negative offset counts from the end of the value.
Whether the offset is positive or negative, if it reaches beyond the value, the result is empty.
Put a space before the minus sign, because `:-` means something else, as we will see below.

```bash
word="abcdefgh"
echo "${word: -3}"             # => fgh
echo "${word: -3:2}"           # => fg
```

### Removing a Prefix or a Suffix

These expansions remove text that matches a pattern from one end of the value.
The patterns are the glob patterns that you met in [Filename Expansion][glob] and used in [Conditionals][conditionals]: `*`, `?` and `[...]`.
Here they match against the value, not against file names.

| Expansion          | Removes                         |
| ------------------ | ------------------------------- |
| `${name#pattern}`  | the shortest match at the start |
| `${name##pattern}` | the longest match at the start  |
| `${name%pattern}`  | the shortest match at the end   |
| `${name%%pattern}` | the longest match at the end    |

```bash
path="/home/alice/photos.tar.gz"
echo "${path#*/}"              # => home/alice/photos.tar.gz
echo "${path##*/}"             # => photos.tar.gz
echo "${path%.*}"              # => /home/alice/photos.tar
echo "${path%%.*}"             # => /home/alice/photos
```

To remember which is which: on a US keyboard `#` is to the left of `%`, and `#` works on the left end of the value.
A doubled symbol removes more.

The pattern must match right at the start (or right at the end) of the value.
If it does not, nothing is removed.

```bash
word="banana"
echo "${word#na}"              # => banana
echo "${word%na}"              # => bana
```

You can use these to get the directory or the extension from a path.

```bash
path="/home/alice/report.txt"
echo "${path%/*}"              # => /home/alice
echo "${path##*.}"             # => txt
```

If the value has no `/`, or no `.`, the pattern does not match, and you get the whole value back.

A common use is to split a value at a separator.

```bash
setting="colour=dark blue"
key=${setting%%=*}             # everything before the first "="
value=${setting#*=}            # everything after the first "="
echo "$key"                    # => colour
echo "$value"                  # => dark blue
```

You do not need quotes on the right side of an assignment: bash does not split the value into words there.
If the value has no `=`, nothing is removed, and both `key` and `value` get the whole string.

### Search and Replace

`${name/pattern/replacement}` replaces the first match of the pattern.
`${name//pattern/replacement}` replaces every match.
Search and replace is _greedy_: each match is as long as possible.

```bash
text="one two two"
echo "${text/two/2}"           # => one 2 two
echo "${text//two/2}"          # => one 2 2
echo "${text//[aeiou]/_}"      # => _n_ tw_ tw_
letters="aXbXc"
echo "${letters/X*/-}"         # => a-
```

Without a replacement, the matches are removed.

```bash
text="one two two"
echo "${text// /}"             # => onetwotwo
```

Begin the pattern with `#` to match only at the start of the value, or with `%` to match only at the end.

```bash
word="banana"
echo "${word/#ba/BA}"          # => BAnana
echo "${word/%na/NA}"          # => banaNA
```

To match a `/`, put a backslash before it.
A backslash also makes `*` or `?` match literally.
In search and replace, write `\#` or `\%` to match a literal `#` or `%` at the start of a pattern.

```bash
date="2025/01/31"
echo "${date//\//-}"           # => 2025-01-31
```

~~~~exercism/advanced
In bash 5.2 and later, `&` in the replacement stands for the matched text, even when the whole expansion is in double quotes.

```bash
word="cat"
echo "${word/a/[&]}"           # => c[a]t
```

To get a plain `&`, put a backslash before it.
The advice and examples in this note are for bash 5.2 and later: older versions can keep the backslash or the quote marks in the result.

This also applies to an `&` that comes from a variable.
Quote that variable to use its value as it is.

```bash
word="cat"
symbol="&"
echo "${word/a/$symbol}"       # => cat (the "a" was replaced, but with itself)
echo "${word/a/"$symbol"}"     # => c&t
```
~~~~

### Quoting and Patterns

Put double quotes around the whole expansion, as you would for a plain variable.
The pattern inside still works as a pattern.

If the pattern comes from a variable, `*`, `?` and `[...]` in the variable's value act as wildcards.
Quote that variable to match its value literally.
In this example, the unquoted `***` matches any text at all, so the whole line is removed.

```bash
line="*** title"
stars="***"
echo "[${line##$stars}]"       # => []
echo "[${line##"$stars"}]"     # => [ title]
```

### Default Values

These expansions deal with a variable that might not have a value.
A variable is _unset_ if it was never given a value, and _empty_ if its value is the empty string, as in `name=""`.

| Expansion          | If `name` is unset or empty                       |
| ------------------ | ------------------------------------------------- |
| `${name:-word}`    | expands to `word`                                 |
| `${name:=word}`    | assigns `word` to `name`, then expands to it      |
| `${name:?message}` | prints `message` as an error and stops the script |

```bash
colour=""
echo "${colour:-green}"        # => green
echo "[$colour]"               # => []
echo "${colour:=red}"          # => red
echo "[$colour]"               # => [red]
```

`:=` cannot assign to positional parameters, so use `:-` with those.

```bash
name=${1:-stranger}
echo "Hello, $name"            # => Hello, stranger (with no argument)
```

With `:?`, a script that is missing a value stops with an error.

```bash
file=${1:?please give a file name}
# => ./myscript: line 1: 1: please give a file name
```

The `1` just before the message is the name of the parameter.
The script name and line number depend on your script.

There is also `${name:+word}`, which works the other way around: it expands to `word` only if `name` has a value.

```bash
title="Dr"
surname="Grey"
echo "${title:+$title }$surname"    # => Dr Grey
title=""
echo "${title:+$title }$surname"    # => Grey
```

Each of these can be written without the colon: `${name-word}`, `${name=word}`, `${name?message}` and `${name+word}`.
In that case, an empty value counts as a value, and only an unset variable is treated as missing.

```bash
colour=""
echo "[${colour-green}]"       # => []
unset colour                   # remove the variable altogether
echo "[${colour-green}]"       # => [green]
```

### Changing Case

`^^` converts a value to uppercase, and `,,` converts it to lowercase.
A single `^` or `,` changes only the first character.

```bash
name="alice"
echo "${name^}"                # => Alice
echo "${name^^}"               # => ALICE
shout="HELLO"
echo "${shout,}"               # => hELLO
echo "${shout,,}"              # => hello
```

Changing case needs bash version 4.0 or later.
The bash that comes with macOS is older.

### One Expansion at a Time

You cannot apply one of these forms to the result of another: something like `${${path##*/}%.*}` is an error.
To do two things to a value, use two steps.

```bash
path="/home/alice/report.txt"
file=${path##*/}               # remove the directories
stem=${file%.*}                # then remove the extension
echo "$stem"                   # => report
```

The bash manual describes these and more in [Shell Parameter Expansion][param-exp].

[variables]: https://exercism.org/tracks/bash/concepts/variables
[glob]: https://exercism.org/tracks/bash/concepts/quoting#h-filename-expansion
[conditionals]: https://exercism.org/tracks/bash/concepts/conditionals
[param-exp]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
