# Introduction

## The Environment

You set a variable in your script, then run another script, and that script cannot see the variable.
This is not a bug.
A variable belongs to the shell that created it, unless you ask bash to pass it on.

The _environment_ is the set of `name=value` pairs that a program receives when it starts.
It is how settings such as your home directory, your language and your preferred editor reach the programs that you run.

### Shell Variables and Environment Variables

A plain assignment creates a _shell variable_.
It exists only in the current shell.

The `export` builtin marks a variable as an _environment variable_.
Programs started by your shell receive a copy of it.

```bash
greeting="hello"
export planet="world"

bash -c 'echo "greeting=${greeting:-not set}, planet=$planet"'
# => greeting=not set, planet=world
```

`bash -c 'commands'` starts a new bash process that runs the commands.
The single quotes matter: they stop the current shell from expanding the variables, so that the new bash does it.

You can assign first and export later.

```bash
colour="blue"
export colour
```

Once a variable is exported it stays exported, so assigning a new value changes what later programs receive.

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

### Inheritance Goes One Way

When your shell starts a program, that program runs as a separate _process_.
The new one is called the _child_, and your shell is its _parent_.

A child process receives a _copy_ of its parent's environment.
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

This is why a script that you run cannot set variables in your shell, or change your current directory.
For example, `exercism download` prints the directory of the downloaded exercise, but it cannot change your shell's current directory to it.

The `source` command (also written `.`) is different: it runs the commands from a file in the current shell, so their changes remain.

```bash
echo 'favourite=coffee' > settings.sh

bash settings.sh
echo "${favourite:-not set}"   # => not set

source settings.sh
echo "$favourite"              # => coffee
```

### Subshells and Child Processes

In [I/O Continued][io-continued] we saw that the command inside `$(...)` runs in a subshell.
A subshell is a child process that starts as a copy of your shell, so it has all your variables, exported or not.
Another script or program is a child process that starts fresh: of your variables, it receives only the environment.

```bash
secret="abc"

echo "$(echo "$secret")"             # SUBSHELL      => abc
bash -c 'echo "${secret:-not set}"'  # CHILD PROCESS => not set
```

In both cases, changes made there do not come back to the current shell.

```bash
secret="abc"

echo "$(secret="xyz"; echo "$secret")"       # => xyz
bash -c 'secret="123"; echo "$secret"'       # => 123
echo "$secret"                               # => abc
```

### Setting a Variable for One Command

An assignment written before a command puts the variable in the environment of that command only.
The current shell is not changed.

```bash
name="Alice"
name="Bob" bash -c 'echo "Hello, $name"'    # => Hello, Bob
echo "$name"                                # => Alice
```

There is no `;` between the assignment and the command: with a `;`, it would be an ordinary assignment that changes the current shell.

This also works with builtins, which run inside the current shell.
The assignment lasts only while the builtin runs.
For example, an empty `IFS` stops `read` from trimming the whitespace around a line.

```bash
input="   some text   "
IFS= read -r line <<< "$input"
echo "<$line>"                 # => <   some text   >
declare -p IFS                 # IFS still has its usual value
```

A common use is to change the language settings for a single command.
For example, `LC_ALL=C` makes `sort` compare characters by their codes, so uppercase letters come before lowercase ones.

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
~~~~

### Inspecting the Environment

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
```

### Common Environment Variables

Some variables are set before your script starts.

| Variable         | Meaning                                                 |
| ---------------- | ------------------------------------------------------- |
| `HOME`           | your home directory                                     |
| `PATH`           | the directories to search for commands                  |
| `PWD`            | the current directory                                   |
| `USER`           | your user name (not set on every system)                |
| `LANG`, `LC_*`   | language, sorting and formatting settings               |

~~~~exercism/caution
By convention, environment variables and the shell's own variables have `UPPERCASE` names.
Use lowercase names for your own variables, so that you do not overwrite one of these by accident.

```bash
PATH="/tmp/report.txt"         # oops: now bash cannot find commands
ls
# => bash: ls: command not found
```
~~~~

~~~~exercism/advanced
### Controlling a Program's Environment

The `env` command can also run a program with a modified environment.

```bash
export planet="world"

# -u removes one variable
env -u planet bash -c 'echo "${planet:-unset}"'        # => unset

# -i starts with an empty environment
env -i colour="red" printenv                           # => colour=red
```
~~~~

[io-continued]: https://exercism.org/tracks/bash/concepts/io-continued
