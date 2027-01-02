# Introduction

## Variable Scope

Suppose a function loops with a variable named `i`, and you call it from a loop that also uses `i`.
The outer loop then misbehaves, because the function and its caller are using the same variable.

The _scope_ of a variable is the part of your script where it can be seen and changed.
Knowing the rules lets you write functions that do not interfere with each other.

### Variables Are Global by Default

By default, a variable assigned in a function belongs to the whole script.
That is also true of variables set by `for`, `read` and `(( ... ))`.

```bash
print_stars() {
    for (( i = 0; i < 5; i++ )); do printf '*'; done
    echo
}

for (( i = 0; i < 3; i++ )); do
    print_stars
done
```

```plaintext
*****
```

We wanted three lines, but got one: the function left `i` equal to 5, so the outer loop stopped.

### Local Variables

As we saw in [Functions][functions], the `local` builtin limits a variable to the function, and to the functions that it calls.

```bash
print_stars() {
    local i
    for (( i = 0; i < 5; i++ )); do printf '*'; done
    echo
}

for (( i = 0; i < 3; i++ )); do
    print_stars
done
```

```plaintext
*****
*****
*****
```

Make a habit of declaring every variable that a function uses for itself.

A local variable that has not been given a value is _unset_, even if there is a global variable with the same name.
`${colour:-unset}` expands to `unset` if `$colour` is empty or unset.
`${colour-unset}` without the colon only expands to `unset` if `$colour` is unset.
We can use that here.

```bash
colour="blue"
paint() {
    local colour
    echo "${colour-unset}"
}
paint                          # => unset
```

### Dynamic Scoping

In many languages, a function can see its own variables and the global variables.
Bash is different.
When a function uses a variable that it has not declared, bash looks in the function that called it, then in that function's caller, and so on out to the global scope.
This is called _dynamic scoping_.

It depends on who calls the function, not on where the function is written.

```bash
greet() {
    echo "Hello, $name"
}

name="world"

from_alice() {
    local name="Alice"
    greet
}

greet                          # => Hello, world
from_alice                     # => Hello, Alice
```

Assignment follows the same rule: it changes the nearest variable with that name.

```bash
set_name() {
    name="Bob"
}

name="world"

demo() {
    local name="Alice"
    set_name
    echo "inside demo: $name"
}

demo                           # => inside demo: Bob
echo "outside: $name"          # => outside: world
```

#### Return a String from a Function

A function can use `return` to return a value by setting the exit status.
However, that can only be used to return a number 0-255.
Command substitution can be used to return a string, but it runs the function in a subshell.
Dynamic scoping offers another way: the caller declares a variable, and the function assigns a value to it.

```bash
# Sets the variables "first" and "last" in the caller.
split_name() {
    read -r first last <<< "$1"
}

main() {
    local first last
    split_name "Ada Lovelace"
    echo "$last, $first"
}

main                           # => Lovelace, Ada
```

Be sure to document this behaviour, as nothing in the call shows which variables will change.

### Subshells

A subshell starts as a copy of the current shell, including its local variables.
Changes to variables are lost when it finishes.

```bash
demo() {
    local total=1
    ( total=2; echo "in the subshell: $total" )
    echo "after it: $total"
}
demo
```

```plaintext
in the subshell: 2
after it: 1
```

A child process, such as another script, sees a local variable only if it is exported.
`local -x` declares a variable that is both local and exported.

```bash
demo() {
    local -x planet="Mars"
    bash -c 'echo "child sees ${planet:-nothing}"'
}
demo                           # => child sees Mars
bash -c 'echo "child sees ${planet:-nothing}"'    # => child sees nothing
```

### The `declare` Builtin

`declare` creates variables and sets their _attributes_.
Inside a function, by default `declare` makes a local variable, just like `local`.

#### Global Variables From Inside a Function

A plain assignment changes the nearest variable with that name, which may be a local variable of a caller.
Use `declare -g` to assign the global variable instead.

```bash
set_mode() {
    declare -g mode="fast"
}

demo() {
    local mode="slow"
    set_mode
    echo "inside demo: $mode"
}

demo                           # => inside demo: slow
echo "outside: $mode"          # => outside: fast
```

~~~~exercism/advanced
`declare -g` needs bash version 4.2 or later.
The bash that comes with macOS is older.
The behaviour shown here, where a caller has a local variable with the same name, was introduced in bash 4.3.
~~~~

#### Read-Only Variables

A _read-only_ variable cannot be changed or unset.
Use `readonly`, or `declare -r`, for values that must stay fixed.

```bash
readonly max_tries=3
max_tries=5
# => bash: max_tries: readonly variable
```

Inside a function, `local -r` makes a variable that is both local and read-only.
`readonly` does not make a local variable: it acts on the nearest variable with that name, which may be a local variable of a caller.
`declare` options can be combined: use `declare -gr` to make a global read-only variable (see the version note above).

```bash
set_limit() {
    declare -gr limit=10
}

demo() {
    local limit=3
    set_limit
    echo "inside demo: $limit"
}

demo                           # => inside demo: 3
echo "outside: $limit"         # => outside: 10
```

~~~~exercism/caution
A function cannot declare a local variable with the same name as a global read-only variable.

```bash
readonly id=7
show() {
    local id=8                 # => bash: local: id: readonly variable
    echo "$id"                 # => 7
}
show
```
~~~~

#### Inspecting Variables

`declare -p` prints a variable with its attributes and value.
It is useful for debugging.

```bash
readonly max_tries=3
declare -p max_tries           # => declare -r max_tries="3"
```

[functions]: https://exercism.org/tracks/bash/concepts/functions
