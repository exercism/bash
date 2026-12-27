# Introduction

## I/O Continued

Redirection connects commands to files, and pipelines connect commands to each other.
Sometimes neither is quite enough.
You may want to hold a command's output in your script to examine it, or hand the output of two commands to a program that expects two filenames.

Bash has two features for this:

* _command substitution_ puts the output of a command into your command line, and
* _process substitution_ lets a command be used where a filename is expected.

### Command Substitution

As we saw in the [Variables][variables] concept, `$(command)` is replaced by whatever the command writes to standard output.

```bash
today=$(date)

# data.txt has 3 lines
echo "There are $(wc -l < data.txt) lines in the file."
# => There are 3 lines in the file.
```

Command substitutions can be nested.
Quotes inside `$(...)` are separate from the quotes around it.

```bash
path=/home/alice/projects/notes.txt
# dirname removes the last part of a path; basename keeps only the last part
parent=$(basename "$(dirname "$path")")
echo "$parent"                 # => projects
```

You may also see the older backtick form, `` `command` ``.
Prefer `$(command)`: it is easier to read and much easier to nest.

Remember to [quote][quoting] a command substitution unless you want word splitting and filename expansion applied to the result.
The exception is a plain assignment such as `today=$(date)`; neither happens there, so quoting is optional.

~~~~exercism/note
The Bash Reference Manual, section 3.4 [Shell Parameters][parameters], says of assigned values:

> All values [in a `name=value` assignment] undergo tilde expansion, parameter and variable expansion, command substitution, arithmetic expansion, and quote removal. ...
> Word splitting and filename expansion are not performed.

That is why the quotes in `today="$(date)"` are not strictly needed, although they do no harm.

[parameters]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameters
~~~~

As a shortcut, bash also provides `$(< file)`, which expands to the contents of a file, the same as `$(cat file)`.

#### Trailing Newlines Are Removed

Command substitution removes _all_ newline characters from the end of the output.
Usually that is what you want, but not always.

```bash
text=$(printf 'hello\n\n\n')
echo "${#text}"                # => 5
```

~~~~exercism/advanced
If you need to keep them, print an extra character after the output and then remove it.

```bash
text=$(printf 'hello\n\n\n'; echo "x")
text=${text%x}                 # remove the trailing "x"
echo "${#text}"                # => 8
```

Note that the exit status of the substitution is now that of `echo`, not `printf`.
~~~~

#### Subshells

The command inside `$(...)` runs in a subshell, which is a copy of the current shell.
Changes it makes to variables or to the current directory are lost when it finishes.

```bash
count=0
increment() { (( count += 1 )); echo "incremented"; }

message=$(increment)
echo "$message"                # => incremented
echo "$count"                  # => 0
```

#### Exit Status

The special variable `$?` holds the exit status of the last command.
The exit status of an assignment like `var=$(command)` is the exit status of the command, so you can test it.

```bash
# --fail: exit with an error status if the server reports an error
# --silent: do not show the progress meter
if ! response=$(curl --silent --fail "$url"); then
    echo "Request failed" >&2
fi
```

~~~~exercism/caution
When you declare a `local` variable and assign it in one step, the exit status is that of `local`, which hides the status of the command.

```bash
my_function() {
    local first=$(false)
    echo "$?"                  # => 0

    local second
    second=$(false)
    echo "$?"                  # => 1
}
```

Declare the variable first, then assign it.
See [ShellCheck SC2155][sc2155], a warning from the ShellCheck linting tool.

[sc2155]: https://www.shellcheck.net/wiki/SC2155
~~~~

#### Capturing Standard Error

Command substitution captures only standard output.
Error messages still go to the terminal.

```bash
# This function writes one line to each stream
noisy() { echo "result"; echo "warning" >&2; }

output=$(noisy)                # "warning" appears on the terminal
echo "$output"                 # => result
```

To capture both streams together, redirect stderr to stdout _inside_ the substitution.

```bash
output=$(noisy 2>&1)
echo "$output"
```

```plaintext
result
warning
```

To capture only standard error, and discard standard output, the order of the redirections matters.

```bash
errors=$(noisy 2>&1 > /dev/null)
echo "$errors"                 # => warning
```

Bash applies redirections from left to right:

1. `2>&1` sends stderr to where stdout currently points, which is into the command substitution.
1. `> /dev/null` then sends stdout to `/dev/null`.

The second step changes only stdout.
stderr does not "follow" stdout: it got a copy of the destination, so it still goes into the command substitution.

To get the two streams separately, send one of them to a file.
The `mktemp` command creates a new, empty temporary file and prints its name.

```bash
error_file=$(mktemp)
output=$(noisy 2> "$error_file")
status=$?
errors=$(< "$error_file")
rm "$error_file"

echo "$output"                 # => result
echo "$errors"                 # => warning
```

~~~~exercism/advanced
It is possible to capture stdout and stderr into two separate variables without using any files.
It takes nested command substitutions, an extra file descriptor, and `eval`.

We don't recommend it: the result is very difficult to read, and it is easy to get subtly wrong.
Use a temporary file instead.
~~~~

### Process Substitution

Some programs want filenames, not input on stdin.
For example, `diff` compares two files.
To compare the output of two commands, you could write each to a temporary file, run `diff`, and remove the files.
Process substitution does this without the files.

The syntax `<(command)` runs the command and is replaced by a filename.
There must be no space between `<` and `(`.
Reading from that file gives you the command's output.

```bash
printf '%s\n' cherry apple banana > old.txt
printf '%s\n' banana apple damson > new.txt

diff <(sort old.txt) <(sort new.txt)
```

```plaintext
3c3
< cherry
---
> damson
```

Here `3c3` means that line 3 changed.
`<` marks the line from the first input, and `>` marks the line from the second.

You can see the filename by printing it.
The exact name depends on your system.

```bash
echo <(true)                   # => /dev/fd/63
```

#### Feeding a Loop

By default, each command in a pipeline runs in a subshell, so variables set in a `while` loop do not show up outside the pipeline.

```bash
count=0
printf '%s\n' a b c | while IFS= read -r line; do
    (( count += 1 ))
done
echo "$count"                  # => 0
```

Redirection, with process substitution, allows you to eliminate that pipeline.
This way the loop runs in the current shell.

```bash
count=0
while IFS= read -r line; do
    (( count += 1 ))
done < <(printf '%s\n' a b c)
echo "$count"                  # => 3
```

Note the two `<` characters, separated by a space.
The first one is an input redirection, and `<(...)` is replaced by the name of the file to read from.

#### Avoiding the Extra Newline of Here Strings

A [here string][heredocs] adds a newline to the end of the string.
When that matters, pipe the output of `printf` instead.

```bash
text="hello"
wc -c <<< "$text"              # => 6
printf '%s' "$text" | wc -c    # => 5
```

#### Reading a String One Character at a Time

One way to visit each character of a string is to loop over its indices.
`${#text}` is the length of the string, and `${text:i:1}` is the one character at position `i`.

```bash
text="a b*"
for (( i = 0; i < ${#text}; i++ )); do
    char=${text:i:1}
    echo "<$char>"
done
```

```plaintext
<a>
< >
<b>
<*>
```

Another way is to have `read` take one character at a time, with the `-n 1` option.
`-d ''` stops `read` from treating a newline as the end of its input, so a newline is read like any other character.
This loop prints the same four lines.

```bash
while IFS= read -r -d '' -n 1 char; do
    echo "<$char>"
done < <(printf '%s' "$text")
```

Using a here string `<<< "$text"` instead of `printf` would add a newline, and the loop would run a fifth time.

The `for` loop lets you use the position of each character, and look at neighbouring characters.
The `while` loop can also read the output of a command directly, without first storing it in a variable.
There are also performance reasons to use a `while read` loop, which we will encounter in a later concept.
In one test with a string of 100,000 characters, the `for` loop took about 24 seconds, and the `while read` loop took less than 0.5 seconds.

~~~~exercism/advanced
### Writing to a Process

The other form, `>(command)`, is replaced by a filename that you can write to.
Whatever is written there becomes the standard input of the command.

It is useful with `tee`, which copies its input to stdout and also to the files you name.

```bash
# save the full log, and also save only the error lines
printf '%s\n' 'INFO start' 'ERROR disk full' 'INFO done' |
    tee >(grep 'ERROR' > errors.log) > full.log
```

Once both commands have finished, `full.log` contains all three lines, and `errors.log` contains the error lines.
(`grep` may finish slightly after `tee`, because a `>(command)` might still be working when the next line of your script runs.)
~~~~

#### Things to Watch For

* A process substitution is not a real file.
  You can read it or write it only once, from start to end.
* If the command inside `<(...)` fails, the command reading from it does not see that failure.
* The command runs at the same time as the rest of your script.
* Process substitution is a bash feature that is not available in every shell, such as `sh`.

### Which One to Use?

| You want                              | Use                            |
| ------------------------------------- | ------------------------------ |
| the output as a string                | `$(command)`                   |
| to give a program a "file" to read    | `<(command)`                   |
| to set variables while reading output | `while ...; done < <(command)` |

[variables]: https://exercism.org/tracks/bash/concepts/variables
[quoting]: https://exercism.org/tracks/bash/concepts/quoting
[heredocs]: https://exercism.org/tracks/bash/concepts/heredocs
