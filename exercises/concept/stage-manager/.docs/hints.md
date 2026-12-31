# Hints

## General

- Use `shift` to remove the first argument, so that `"$@"` holds only the command.
- Quote your expansions: titles, names and file names may contain spaces.
- The bash manual describes the [environment][environment].

## 1. Check a variable

- The `printenv` command reports, through its exit status, whether a variable is in the environment.
- You do not want `printenv` to show the value.

## 2. Announce the show

- A plain assignment creates a variable that other programs cannot see.

## 3. Give a cue

- An assignment can be written in front of a command.

## 4. Keep the budget private

- The `export` builtin has an option that stops a variable being exported, without removing it.
- A parameter expansion can supply a default value.

## 5. Load the settings

- Running the file as a script cannot set variables in your script, but there is another way to run its commands.
- The variables from the file still need to be exported.

[environment]: https://www.gnu.org/software/bash/manual/bash.html#Environment
