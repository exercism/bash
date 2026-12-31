# Instructions

It is opening week at the theatre, and you are the stage manager.
You are writing a script, `stage_manager.sh`, that runs other programs on behalf of your crew, and controls what each of them is told.

The script is run with a command name, followed by the arguments for that command:

```text
bash stage_manager.sh <command> [args...]
```

The stub already calls the function that matches the command.
Your job is to write the body of each function.

Several functions are given another command to run, with its arguments.
Writing `"$@"` by itself, where a command would go, runs the command held in the positional parameters.

## 1. Check a variable

The `check` command takes the name of a variable.

If programs started by the script would receive that variable, print `<NAME>: exported`.
Otherwise, print `<NAME>: not exported`.
The `check` command succeeds in both cases.

```console
$ PROP=skull bash stage_manager.sh check PROP
PROP: exported

$ bash stage_manager.sh check BASH_VERSION
BASH_VERSION: not exported
```

## 2. Announce the show

The `announce` command takes the title of the show, followed by a command.

Run the command so that it receives the title in an environment variable named `SHOW`.

```console
$ bash stage_manager.sh announce Hamlet printenv SHOW
Hamlet
```

## 3. Give a cue

The `cue` command takes the name of a cue, followed by a command.

Run the command with an environment variable named `CUE` holding the name of the cue.
Only that command should receive it.

Afterwards, print `after: ` followed by the value of `CUE` in your script, or `none` if it has no value.

```console
$ bash stage_manager.sh cue lights printenv CUE
lights
after: none
```

## 4. Keep the budget private

The `private` command takes a command.
The script may have received an environment variable named `BUDGET`.

Run the command so that it does not receive `BUDGET`.
The script itself must keep the value.

Afterwards, print `budget: ` followed by the value of `BUDGET`, or `none` if it has no value.

```console
$ BUDGET=500 bash stage_manager.sh private bash -c 'echo "${BUDGET-hidden}"'
hidden
budget: 500
```

## 5. Load the settings

The `load` command takes the path of a settings file, followed by a command.

The settings file assigns two variables, `THEATRE` and `SEATS`.
Run the command so that it receives both of them as environment variables.

```console
$ cat theatre.env
THEATRE="Old Vic"
SEATS=1000

$ bash stage_manager.sh load ./theatre.env bash -c 'echo "$THEATRE, $SEATS seats"'
Old Vic, 1000 seats
```
