# Introduction

## Associative Arrays

Associative arrays use strings for indices, not numbers.
Everything described in the [Arrays][arrays] concept applies for associative arrays, but with a few small differences.
Generally, we use the term "key" not "index": associative arrays map keys to values.

### Declaring an Associative Array

Unlike arrays, associative arrays **must** be declared.
Use the `-A` option to `declare` (or `local` in a function):

```bash
declare -A mymap

myfunc() {
    local -A my_local_map
    # ...
}
```

### Initializing an Associative Array

The key-value pairs are specified within the parenthesized list:

```bash
mymap=([first]=foo [second]=bar [third]=baz)
declare -p mymap
```

This outputs:

```
declare -A mymap=([second]="bar" [first]="foo" [third]="baz")
```

~~~~exercism/note
Be aware that associative arrays are **unordered**.
~~~~

The declaration and initialization can happen in one line.

```bash
declare -A mymap=([first]=foo [second]=bar [third]=baz)
```

In bash 5.1 and later, the initialization can use a `(key value key value ...)` list.

```bash
declare -A mymap=(first foo second bar third baz)
```

~~~~exercism/caution
This `(key value ...)` syntax requires separate words in the compound assignment, so expanding another array directly does **not** work as expected:

```bash
kv=(first foo second bar)
declare -A m=("${kv[@]}")
declare -p m
# => declare -A m=(["first foo second bar"]="")
```

Instead of splitting `"${kv[@]}"` into alternating keys and values, Bash treats the entire expansion as a single key with an empty value (and fails with `bad array subscript` if `kv` is empty).
To populate an associative array from an indexed array, loop over its indices two at a time and assign each pair explicitly.
~~~~

### Accessing Values

The same syntax as for numerically-indexed arrays is used to access elements: `${mymap[$key]}`.

Associative array keys are not evaluated in an arithmetic context.
The usual parameter expansion syntax (the `$`) is required.

### Checking whether a Key Exists

Use the `-v` test, similar to [numerically-indexed arrays][arrays]:

```bash
if [[ -v 'mymap[$key]' ]]; then
    echo "$key is in the map"
fi
```

This distinguishes a missing key from a key whose value is an empty string.

~~~~exercism/caution
Keep the single quotes, so that `-v` receives the literal text `mymap[$key]` and expands `$key` itself.
Without them, bash versions before 5.2 give wrong answers for keys such as `*` or `a]b`, and will run a command substitution found in a key.
~~~~

~~~~exercism/advanced
Checking for a key this way needs bash version 4.3 or later.
Bash 4.2 gives no error, but reports every key as missing.
The bash that comes with macOS is older.
~~~~

### Assigning to an Associative Array

Assignment uses the same syntax as for numerically-indexed arrays:

```bash
mymap[$key]="$value"
```

### Removing a Key

Use the `unset` command, as you saw in the [Arrays][arrays] concept.

```bash
unset 'mymap[$key]'
```

~~~~exercism/note
The single quotes stop the _shell_ from expanding `$key`, so `unset` receives the literal text `mymap[$key]`.
The `unset` command itself then expands `$key` when it works out which element to remove.
This also keeps a key containing spaces or glob characters intact.
~~~~

### Counting the Keys

The number of key-value pairs is given by the same syntax as the length of an array:

```bash
echo "${#mymap[@]}"
```

### Iterating

You can use a `for value in "${mymap[@]}"` loop to iterate.
However, you typically also want the key to go along with the value.

Use the `"${!mymap[@]}"` syntax we saw in the [Arrays][arrays] concept.

```bash
for key in "${!mymap[@]}"; do
    echo "$key -> ${mymap[$key]}"
done
```

This outputs

```
second -> bar
first -> foo
third -> baz
```

Remember, there is no order to the keys.

[arrays]: https://exercism.org/tracks/bash/concepts/arrays
