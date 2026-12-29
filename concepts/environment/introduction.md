# Introduction to The Environment

The _environment_ is a set of `name=value` pairs that a program receives when it starts.
It is how settings such as your home directory, your language and your preferred editor reach the programs that you run.

The variables in your shell may not be part of the environment.
If you set a variable in your script and then run a second script, the second script cannot see the variable unless you ask bash to make it available.

## Shell Variables and Environment Variables

A plain assignment to a new name creates a _shell variable_.
Programs that you run do not receive it.
If the name is already exported, as `HOME` is, assigning to it changes the value that programs receive.

The `export` builtin marks a variable as an _environment variable_.
Programs started by your shell receive a copy of it.

`bash -c 'commands'` starts a second bash, which runs the commands.
We use it here as a small stand-in for running another script.
Keep the single quotes: with double quotes, your current shell would fill in the variables before the second bash starts.

```bash
greeting="hello"
export planet="world"

bash -c 'echo "greeting=${greeting:-not set}, planet=$planet"'
# => greeting=not set, planet=world
```

A script reads an environment variable like any other variable.
This lets you change what a script does without editing it.

```bash
echo 'echo "${GREETING:-Hello}, world"' > greet.sh

bash greet.sh                  # => Hello, world
export GREETING="Howdy"
bash greet.sh                  # => Howdy, world
```

You can assign first and export later.

```bash
colour="blue"
export colour
```

Once a variable is exported it stays exported, so assigning a new value changes what later programs receive.

You can also export and assign in one step.

```bash
export colour="blue"
colour="green"
bash -c 'echo "$colour"'       # => green
```

To stop exporting a variable but keep it in the current shell, use `export -n`.
To remove it completely, use `unset`.

```bash
export -n colour
echo "$colour"                 # => green
bash -c 'echo "$colour"'       # prints an empty line

unset colour
echo "${colour:-no colour}"    # => no colour
```

## Inheritance Goes One Way

A running program is called a _process_.
When your script runs another program or script, that starts a new process: the _child_.
The script that started it is the _parent_.

A program or script that you run receives a _copy_ of its parent's environment.
The child can change its copy, but the parent never sees the change.

```bash
export count=1
bash -c 'count=2; echo "in the child: $count"'
echo "in the parent: $count"
```

```plaintext
in the child: 2
in the parent: 1
```

A child also starts in the same current directory as its parent.
If the child changes to another directory, the parent stays where it was.

This is why a script that you run cannot set variables in your shell, or change your current directory.
The same is true of any program.
For example, `exercism download` prints the directory of the downloaded exercise but cannot take you there, so you run `cd` yourself.

The `source` command (also written `.`) is different: it runs the commands from a file in the current shell, so their changes remain.
Give the path, as in `./settings.sh`: with a bare name, `source` looks in the `PATH` directories first.

```bash
echo 'favourite=coffee' > settings.sh

bash settings.sh
echo "${favourite:-not set}"   # => not set

source ./settings.sh
echo "$favourite"              # => coffee
```

## Subshells and Child Processes

In [I/O Continued][io-continued] we saw that the command inside `$(...)` runs in a subshell.
A subshell is also a child process, but it starts differently from a program or script that you run.
A subshell starts as a copy of your shell, so it has all your variables, exported or not.
A script or program starts fresh, and receives only the exported ones.

Inside `$(...)`, it is the subshell that expands `$secret`, even within double quotes.
With `bash -c`, we use single quotes so that the new bash does the expanding.

```bash
secret="abc"

echo "$(echo "$secret")"             # SUBSHELL      => abc
bash -c 'echo "${secret:-not set}"'  # CHILD PROCESS => not set
```

Neither can change the variables in your shell.

```bash
secret="abc"

echo "$(secret="xyz"; echo "$secret")"       # => xyz
bash -c 'secret="123"; echo "$secret"'       # => 123
echo "$secret"                               # => abc
```

## Setting a Variable for One Command

An assignment written before a command puts the variable in the environment of that command only.
The current shell is not changed.

```bash
name="Alice"
name="Bob" bash -c 'echo "Hello, $name"'    # => Hello, Bob
echo "$name"                                # => Alice
```

There is no `;` between the assignment and the command: with a `;`, it would be an ordinary assignment that changes the current shell.
The new bash would then not receive `name` at all, unless `name` was already exported.

Builtins such as `read` run inside your shell, not as a child process.
An assignment before a builtin or a function still lasts only while that command runs.
For example, an empty `IFS` stops `read` from trimming the whitespace around a line.

```bash
input="   some text   "
read -r line <<< "$input"
echo "<$line>"                 # => <some text>

IFS= read -r line <<< "$input"
echo "<$line>"                 # => <   some text   >
```

A common use is to change the language settings for a single command.
`LC_ALL` overrides all the language settings.
The value `C` is the name of a basic, built-in set of rules (also called `POSIX`), which sorts all uppercase letters before all lowercase ones.
With many other settings, such as US English, `sort` would print `apple`, `banana`, `Cherry`.

```bash
printf '%s\n' banana Cherry apple | LC_ALL=C sort
```

```plaintext
Cherry
apple
banana
```

~~~~exercism/caution
The shell expands a command's arguments _before_ the temporary assignment takes effect.

```bash
name="Alice"
name="Bob" echo "Hello, $name"    # => Hello, Alice
```

The current shell replaces `$name` with `Alice`, and only then runs `echo`.
In the earlier example, the single quotes left `$name` for the new bash to expand.
~~~~

## Inspecting the Environment

The `env` command, run with no arguments, prints all the environment variables.
`printenv` does the same, and can also print particular variables.

```bash
export planet="world"
printenv planet                # => world
# in a grep pattern, ^ means the start of the line
env | grep '^planet='          # => planet=world
```

`printenv` exits with a non-zero status if the variable is not in the environment.

```bash
greeting="hello"
if ! printenv greeting; then
    echo "greeting is not exported"
fi
# => greeting is not exported
```

Bash can show you how a variable is declared: `declare -p` prints `-x` for an exported one.

```bash
declare -p planet              # => declare -x planet="world"
declare -p greeting            # => declare -- greeting="hello"
```

## Common Environment Variables

Your system and shell usually set these variables for you.
You can read them like any variable, for example `"$HOME"`.

| Variable         | Meaning                                                 |
| ---------------- | ------------------------------------------------------- |
| `HOME`           | your home directory                                     |
| `PATH`           | the directories to search for commands                  |
| `PWD`            | the current directory                                   |
| `USER`           | your user name (not set on every system)                |
| `LANG`, `LC_*`   | language, sorting and formatting settings               |

~~~~exercism/caution
By convention, variables that the shell or system provides, and variables meant to be passed to programs (such as `GREETING` above), have `UPPERCASE` names.
Use lowercase names for variables that only your script uses, so that you do not overwrite one of these by accident.
The short examples here also export lowercase names, to keep them apart from real settings.

```bash
PATH="/tmp/report.txt"         # meant as "the path to my report"
ls
# => bash: ls: command not found
```

Bash now looks for `ls` only in `/tmp/report.txt`, so it cannot find it.
If you try this in your terminal, open a new one afterwards.
~~~~

[io-continued]: https://exercism.org/tracks/bash/concepts/io-continued
