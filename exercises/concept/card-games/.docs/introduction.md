# Introduction

## More about Arrays

We introduced arrays in the [Arrays][arrays] concept.
This document will show more ways to use arrays.

### Concatenating the Elements of an Array into a Single String

In the previous Arrays concept, you saw `"${myarray[@]}"`, with the `@` index, used to expand the array into the individual elements.
But sometimes you want to join all the elements into a single string.
For this, use the `*` index:

```bash
echo "${myarray[*]}"
```

The double quotes are required: the elements are only joined when the expansion is quoted.
Without quotes, `${myarray[*]}` behaves like `${myarray[@]}`: the elements are expanded separately, and are then subject to word splitting and filename expansion.

Bash uses the _first character_ of the `IFS` builtin variable as the separator character.
By default, `$IFS` consists of space, tab and newline.

```bash
myarray=(one two three four)
mystring="${myarray[*]}"
declare -p mystring
# => declare -- mystring="one two three four"
```

We can manipulate the `IFS` variable to use a different separator character:

```bash
myarray=(one two three four)
IFS=","
mystring="${myarray[*]}"
declare -p mystring
# => declare -- mystring="one,two,three,four"
```

That assignment changes `IFS` for the rest of the script, which affects later word splitting.
`unset IFS` restores the default splitting and joining behaviour.

```bash
unset IFS
```

To avoid modifying `IFS` in the current shell, change it in a subshell:

```bash
(IFS=","; echo "${myarray[*]}")
# => one,two,three,four
```

The parentheses create a subshell (a copy of the current shell).
When the commands inside the parentheses complete, the subshell exits, and the changed `IFS` variable disappears.

Note that this will not work: `IFS="," echo "${myarray[*]}"` -- the parameter expansion is performed first, _before_ the shell applies the modified `IFS` variable to the `echo` command.

~~~~exercism/advanced
<details><summary>
We can encapsulate this into a function.
Click for details.
</summary>

```bash
join() {
    local IFS=$1
    shift
    local elements=("$@")
    echo "${elements[*]}"
}

join ":" "${myarray[@]}"     # note, the "@" index
# => one:two:three:four
```

Making `IFS` local to the function means we don't have to save and restore the global value.

As a refinement, the special parameter `"$*"`, when quoted, has the same functionality so we don't need to save a copy of the function's arguments:

```bash
join() {
    local IFS=$1
    shift
    echo "$*"
}
```

</details>
~~~~

### Splitting a String into an Array

To go the other way, from a single string to an array, use the [`read` builtin][read] with the `-a` option.
It splits a line of input into words, and stores each word in an element of the array you name.

```bash
line="one two three four"
read -r -a words <<< "$line"
declare -p words
# => declare -a words=([0]="one" [1]="two" [2]="three" [3]="four")
```

The `<<<` operator is a _here string_: it provides the string as the input of the command.
As you saw in [Looping][looping], the `-r` option keeps backslashes as plain characters.

`read` uses the characters in `IFS` to decide where to split.
Assign `IFS` in front of the command to use a different separator, and the change applies only to the `read` command:

```bash
csv="Ann Smith,*,Bob"
IFS="," read -r -a names <<< "$csv"
declare -p names
# => declare -a names=([0]="Ann Smith" [1]="*" [2]="Bob")
```

This works because `read` itself uses `IFS` while it runs.
In the `echo` example earlier, the arguments were expanded before `echo` ran.

You may see `words=($line)` used to split a string.
That unquoted expansion is also subject to filename expansion, so a word like `*` is replaced with the names of files.
**Using `read -r -a` with a quoted string, such as `<<< "$line"`, is the safest way to split a string**: `read` never expands the words to filenames.

~~~~exercism/note
`read` reads only one line, so anything after the first newline in the string is ignored.
Also, one separator at the end of the string does not add an empty element: with `IFS=","`, the string `a,b,` is split into two elements.
~~~~

### Array Slices

The `"${variable:offset:length}"` [parameter expansion][parameter-expansion] extracts a _substring_ from a string variable.
The same syntax expands a slice of an array.

```bash
myarray=(one two three four)

subarray=("${myarray[@]:0:2}")
declare -p subarray
# => declare -a subarray=([0]="one" [1]="two")

subarray=("${myarray[@]:1:3}")
declare -p subarray
# => declare -a subarray=([0]="two" [1]="three" [2]="four")
```

Omitting the length part means "from the offset to the end of the array":

```bash
subarray=("${myarray[@]:2}")
declare -p subarray
# => declare -a subarray=([0]="three" [1]="four")
```

In a sparse array, the offset is an index, not a position: the slice starts with the first element whose index is at least the offset.

```bash
sparse=([2]=a [5]=b [9]=c)
echo "${sparse[@]:1:2}"
# => a b
```

### Passing an Array to a Function

This is not as straightforward as other languages you might know.
There are two main techniques to pass an array to a function.

#### Pass the Elements

In the first technique, you pass all of the array's values and collect them into a local array in the function.

```bash
myfunc() {
    local array_copy=("$@")
    # do stuff with array_copy
    declare -p array_copy
}

array_original=(11 22 33 44)
myfunc "${array_original[@]}"
# => declare -a array_copy=([0]="11" [1]="22" [2]="33" [3]="44")
```

The function's array holds a _copy_ of the values.
Any changes made to the array in the function are not reflected in the outer scope.

#### Pass the Array Name

This technique is more like the "pass by reference" capability you might know from other languages.
You pass the array _name_ as a string.
The function will create a local variable with the "nameref" attribute.
This local array and the global array (whose name we passed in) are _the same array_.
Namerefs require bash 4.3 or later.

```bash
myfunc() {
    # note the `-n` option
    local -n local_array=$1

    # do stuff with local_array
    local i
    for i in "${!local_array[@]}"; do
        printf '%d => %s\n' "$i" "${local_array[i]}"
    done

    # we can mutate it
    local_array+=(55 66 77)
}

array_original=(11 22 33 44)
myfunc "array_original"
# => 0 => 11
# => 1 => 22
# => 2 => 33
# => 3 => 44

# show the mutated array
declare -p array_original
# => declare -a array_original=([0]="11" [1]="22" [2]="33" [3]="44" [4]="55" [5]="66" [6]="77")
```

Namerefs also work with associative arrays, and "scalar" variables (that contain a string value).

~~~~exercism/note
Inside the function, `declare -p local_array` is not extremely helpful.
It will just emit `declare -n local_array="array_original"`.
You can get the detailed information about the array by inspecting the passed-in array name: `declare -p "$1"`.
~~~~

~~~~exercism/caution
The nameref must have a different name than the passed-in array.
Otherwise bash emits "circular name reference" warnings, and the function may not see or change the array you meant.

```bash
myfunc() {
    local -n a=$1
    local IFS=,
    echo "${a[*]}"
}

# same name as the function's local variable
a=(one two three)
myfunc a
```

```none
bash: local: warning: a: circular name reference
bash: warning: a: circular name reference
bash: warning: a: circular name reference
bash: warning: a: circular name reference
one,two,three
```

Older versions of bash print an empty line instead of `one,two,three`.
~~~~

### The Positional Parameters are "Array-like"

In shells that aim to conform to the POSIX standard only (such as `ash` and `dash`), there are no arrays.
The closest you can get is to use the positional parameters.

* The positional parameters are accessed by index: `$1`, `$2`, etc.
* They are expanded into individual elements with `"$@"`
* They are concatenated into a single string with `"$*"`
* The number of parameters is `$#`

Use the `set` command to assign values to them.
The `--` tells `set` that everything after it is a value, not an option.

```sh
set -- one two three
set -- "$@" four

for item in "$@"; do
    echo "do something with $item"
done
```

If your goal is to write "portable" shell scripts, you'll use the positional parameters to store a "list" of values.

[arrays]: https://exercism.org/tracks/bash/concepts/arrays
[parameter-expansion]: https://exercism.org/tracks/bash/concepts/parameter-expansion
[read]: https://www.gnu.org/software/bash/manual/bash.html#index-read
[looping]: https://exercism.org/tracks/bash/concepts/looping
