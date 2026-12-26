# Instructions

It is the night of the annual audit at the city museum.
You are writing a script, `museum_audit.sh`, to help the curator check the exhibits and the equipment that protects them.

The script is run with a command name, followed by the arguments for that command:

```text
bash museum_audit.sh <command> [args...]
```

The stub already calls the function that matches the command.
Your job is to write the body of each function.

## 1. Label an exhibit

The museum stores a record of each exhibit at a path like `/museum/<gallery>/<item>`.

The `label` command takes one path, and prints the name of the gallery, a colon and a space, then the name of the item.

```console
$ bash museum_audit.sh label "/museum/ancient rome/bronze helmet"
ancient rome: bronze helmet
```

## 2. Check a piece of equipment

The `check` command takes another command, with its arguments, and runs it.
Writing `"$@"` by itself, where a command would go, runs the command held in the positional parameters.

Capture everything that command prints, on both standard output and standard error.
If it succeeds, print `OK: ` followed by what it printed.
If it fails, print `FAILED (<status>): ` followed by what it printed, where `<status>` is its exit status.

The `check` command itself succeeds in both cases.

```console
$ bash museum_audit.sh check echo "all cases locked"
OK: all cases locked

$ bash museum_audit.sh check bash -c 'echo "door open"; exit 3'
FAILED (3): door open
```

## 3. Report only the problems

The `problems` command also runs another command, but it cares only about the error messages.

Discard the command's standard output, and capture its standard error.
If there are error messages, print `Problems: ` followed by the messages.
Otherwise, print `No problems`.

The `problems` command itself succeeds, even if the command it runs fails.

```console
$ bash museum_audit.sh problems bash -c 'echo "lights on"; echo "camera broken" >&2'
Problems: camera broken

$ bash museum_audit.sh problems echo "lights on"
No problems
```

## 4. Find the missing items

The `missing` command takes two files: the catalogue, and the list of items actually found on the shelves.
Both files have one item per line, in no particular order.

Print the items that are in the catalogue but not on the shelves, in sorted order.

The `comm` command compares two _sorted_ files.
With the `-23` option, it prints only the lines that are found in the first file and not in the second.

Do this without creating any temporary files.

```console
$ cat catalogue.txt
vase
coin
mask
amulet

$ cat shelf.txt
mask
vase

$ bash museum_audit.sh missing catalogue.txt shelf.txt
amulet
coin
```

## 5. Count the duplicates

Some items seem to have been recorded more than once.

The `duplicates` command takes the shelf file.
For each item that appears more than once, print `Duplicate: ` followed by the item, in sorted order.
Finally, print `Duplicated items: ` followed by the number of different items that were repeated.

The `uniq -d` command prints one copy of each repeated line in _sorted_ input.

```console
$ cat shelf.txt
vase
coin
mask
vase
coin
vase

$ bash museum_audit.sh duplicates shelf.txt
Duplicate: coin
Duplicate: vase
Duplicated items: 2
```
