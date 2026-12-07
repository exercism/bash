# Hints

## General

- Read about [pipelines][pipelines] and [lists of commands][lists] in the bash manual, or the track's pipelines concept page.
- Each command in a pipeline reads the output of the command before it.
- The commands `grep`, `cut`, `sort`, `uniq`, `head` and `tail` each do one small job.
  Read their manual pages to find the options you need.
- Try each pipeline one command at a time.
  Add the next command only when the output so far looks right.

## 1. List the sources of the errors

- Keep only the lines that have `ERROR` as the level.
- Use `cut` to select a field, and tell it which character separates the fields.
- `sort` has an option to remove duplicate lines.

## 2. Find the most common level

- Start by selecting the level of each entry.
- `uniq` only compares lines that are next to each other, so sort the lines first.
- `uniq` can print the count of the lines that it combines.
  That puts the count in front of each line, after some spaces.
- Sort the counted lines again, this time by number, so that the biggest count comes first.
- `head` takes lines from the start of its input.
- Remove the count from the output.
  `tr` can squeeze repeated spaces into one, and then `cut` can select a field.

## 3. Show the recent errors

- Start with the same `grep` as in the first task.
- `tail` takes lines from the end of its input, and its option takes the number of lines to take.
- To print the source and the message, `cut` can select a range of fields: a number followed by a dash selects that field and every field after it.

## 4. Raise the alarm

- `grep` has an option that makes it print nothing.
  Its exit status can be used to tell if it found anything.
- The `&&` operator runs the next command only if the previous one succeeded.
- The exit status of a list of commands is the exit status of the last command that ran.
  If `grep` finds nothing, its exit status is not zero.

## 5. Check the log file

- Use the same quiet `grep` as in the previous task, with an option that lets one pattern match either word.
- The `||` operator runs the next command only if the previous one failed.
- The `exit` command ends the script.
  It takes an optional argument that sets its exit status, and defaults to the prior exit status.

[pipelines]: https://www.gnu.org/software/bash/manual/html_node/Pipelines.html
[lists]: https://www.gnu.org/software/bash/manual/html_node/Lists.html
