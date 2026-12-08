# Hints

## General

- Read about [redirections][redirections] in the bash manual.
- A redirection belongs to a command: write the operator and the file name after the command and its arguments.
- Standard output and standard error are separate streams, and each can be redirected on its own.

## 1. Start a new day

- `echo` prints a line of text.
- One of the operators sends standard output to a file, replacing whatever was in it.

## 2. Record an entry

- This is much like the first task, with an operator that adds to the end of a file instead.

## 3. Prepare the radio broadcast

- `tr` takes two sets of characters, and replaces characters from the first set with those in the second.
  The sets can be ranges or character classes, such as the ones for lowercase and uppercase letters.
- One operator makes a command read its standard input from a file.
- A command can have more than one redirection.

## 4. Collect the station reports

- `"$@"` expands to all of the remaining arguments, which suits `cat`.
- Standard error is file descriptor 2.
  Put that number in front of an operator to redirect it.
- The faults file needs the operator that adds to the end of a file.

## 5. Keep a transcript of an inspection

- Run the command once, with two redirections on it.
- One redirection sends standard output to the file, and the other sends standard error to wherever standard output is going.
- The order in which you write the two redirections matters, because bash processes them from left to right.

## 6. Silence the noisy equipment

- There is a special file that discards everything written to it.
- Redirect only the stream that you want to lose.

## 7. Sound the alarm

- `echo` writes to standard output.
- A redirection can be copied: send standard output to wherever standard error is going.

[redirections]: https://www.gnu.org/software/bash/manual/bash.html#Redirections
