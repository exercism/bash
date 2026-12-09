# Instructions

You are the keeper of a lighthouse, and you want a script to help you with the paperwork.

You have seven tasks, and they all belong to the same script.
The first argument names the task to perform.
The script you are given already runs specific blocks of code for each task; your job is to fill in those blocks.
File names may contain spaces, so remember to quote them.

Do not print anything unless a task asks for it.

## 1. Start a new day

The arguments are the logbook file and a date.
Write the line `Log for <date>` to the logbook.
If the logbook already exists, its old contents must be replaced.

```text
$ bash lighthouse_logbook.sh new-day logbook.txt '12 March'
$ cat logbook.txt
Log for 12 March
```

## 2. Record an entry

The arguments are the logbook file and the text of an entry.
Add the entry as a new line at the end of the logbook, keeping the earlier lines.

```text
$ bash lighthouse_logbook.sh record logbook.txt 'ship sighted'
$ cat logbook.txt
Log for 12 March
ship sighted
```

## 3. Prepare the radio broadcast

The radio operator wants the text of the logbook in uppercase.
The arguments are the name of the logbook file and the name of the broadcast file.
Take the text inside the logbook file, change its letters to uppercase, and write the result to the broadcast file, replacing anything already there.
Do not change the logbook file.

The `tr` command can change the letters, but it does not accept file names: it reads from standard input.

```text
$ bash lighthouse_logbook.sh broadcast logbook.txt radio.txt
$ cat radio.txt
LOG FOR 12 MARCH
SHIP SIGHTED
```

## 4. Collect the station reports

Other stations along the coast leave their reports in files, but sometimes a file is missing.
The arguments are a report file, a faults file, and then any number of station files.

Write the contents of the station files to the report file, replacing its old contents.
Add any error messages to the end of the faults file, keeping what is already there.

The `cat` command prints the content of files, and writes an error message if it cannot read a file.
The exit status of this task is not checked.

```text
$ bash lighthouse_logbook.sh collect report.txt faults.txt north.txt west.txt
$ cat report.txt
north: all clear
$ cat faults.txt
cat: west.txt: No such file or directory
```

## 5. Keep a transcript of an inspection

The arguments are a transcript file, and then a command with its arguments.
The script can run that command with `"$@"`.

Run the command, and write both its standard output and its standard error to the transcript file, replacing its old contents.

```text
$ bash lighthouse_logbook.sh inspect transcript.txt ls north.txt west.txt
$ cat transcript.txt
ls: west.txt: No such file or directory
north.txt
```

## 6. Silence the noisy equipment

The arguments are a command with its arguments.
Run the command, and discard its error messages.
Its standard output must still be printed.

```text
$ bash lighthouse_logbook.sh quiet ls north.txt west.txt
north.txt
```

## 7. Sound the alarm

An alarm must not get mixed up with the ordinary paperwork.
The argument is a message.
Print `ALARM: <message>` to standard error, and print nothing to standard output.

```text
$ bash lighthouse_logbook.sh alarm 'lamp has failed'
ALARM: lamp has failed
$ bash lighthouse_logbook.sh alarm 'lamp has failed' 2> /dev/null
```
