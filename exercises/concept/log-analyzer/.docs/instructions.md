# Instructions

You are the on-call engineer for a web service, and you want a script to help you investigate its log file.

Each line of the log file is one entry.
The fields of an entry are separated by single spaces:

```text
2024-03-01 08:00:05 ERROR db connection lost
```

- The first field is the date, and the second is the time.
- The third is the _level_ of the entry: `INFO`, `WARN`, `ERROR` or `CRITICAL`.
- The fourth is the _source_, the name of the part of the service that wrote the entry.
- The rest of the line is the message, which is made up of one or more words.

You have five tasks, and they all belong to the same script.
The first argument names the task to perform, and the first of the remaining arguments is always the name of the log file.
The script you are given already runs the right part of the code for each task, so you only need to fill in each part.
The log file name may contain spaces, so remember to quote it.

Ordinary text tools such as `grep`, `cut`, `sort`, `uniq`, `head` and `tail` are all you need.

~~~~exercism/note
You may already know a powerful tool such as `awk`.
The purpose of this exercise is to practice building pipelines, so stick to the simpler tools.
~~~~

Do not print anything other than the requested output.

## 1. List the sources of the errors

Print the name of each source that logged at least one `ERROR` entry.
Print one name per line, in alphabetical order, and print each name only once.

```text
$ bash log_analyzer.sh error-sources service.log
cache
db
web
```

## 2. Find the most common level

Print the level that is used by the greatest number of entries.
You can assume that there is only one such level.

```text
$ bash log_analyzer.sh common-level service.log
INFO
```

## 3. Show the recent errors

The second argument is a number.
Print the source and the message of that many `ERROR` entries, taken from the end of the log file.
Print them in the order in which they appear in the log file.
If there are fewer `ERROR` entries than that, print all of them.

```text
$ bash log_analyzer.sh recent-errors service.log 2
db query failed
cache eviction failed
```

## 4. Raise the alarm

If the log file has any `CRITICAL` entry, print `page the on-call engineer`.
Otherwise, print nothing.

In both cases, the script must exit with status 0.

```text
$ bash log_analyzer.sh alert service.log
$ echo $?
0
```

## 5. Check the log file

If the log file has any `ERROR` entry or any `CRITICAL` entry, print `problems found` and exit with status 1.
Otherwise, print nothing and exit with status 0.

```text
$ bash log_analyzer.sh check service.log
problems found
$ echo $?
1
```
