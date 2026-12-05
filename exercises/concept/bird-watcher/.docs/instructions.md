# Instructions

You are an avid bird watcher.
Every day you count the birds that visit your garden, and now you want a script to help you work with those counts.

You have five tasks, and they all belong to the same script.
The first argument names the task to perform, and the remaining arguments are the data for that task.
The script you are given already runs the right part of the code for each task, so you only need to fill in each part.
Do not print anything other than the requested output.

## 1. Count all the birds

The arguments are the number of birds you counted on each day.
There can be any number of days, including none at all.

Print the total number of birds.

```text
$ bash bird_watcher.sh total 2 5 0 7 4
18
```

## 2. Find the first quiet day

The arguments are the daily counts.
A quiet day is a day when you saw no birds at all.

Print the number of the first quiet day, where the first day is day 1.
If there was no quiet day, print `none`.
Stop looking as soon as you find a quiet day.

```text
$ bash bird_watcher.sh quiet-day 2 5 0 7 0
3
```

## 3. Draw a bar of a chart

The argument is the number of birds you counted on one day.

Print one line containing one `*` for each bird.
If there were no birds, print an empty line.

```text
$ bash bird_watcher.sh chart 3
***
```

## 4. Predict when you will reach your goal

Spring is coming, and you expect to see one more bird each day than the day before.
The first argument is the total number of birds you want to see.
The second argument is the number of birds you expect to see on the first day.

Print the number of days needed for the total to reach or pass the goal.
If the goal is 0, print `0`.

For example, with 2 birds on the first day, you expect to see 2, 3, 4 and then 5 birds.
The totals after each day are 2, 5, 9 and 14, so a goal of 10 birds takes 4 days.

```text
$ bash bird_watcher.sh goal 10 2
4
```

## 5. Summarize your log file

You have also been keeping a log file, with one line for each day.
A line contains either the number of birds you saw, or the word `rain` for a day when you stayed indoors.
The last line of the file might not end with a newline.

The argument is the name of the file.
Print the total number of birds, and the number of days that you were watching.
Rainy days are not days that you were watching.

If the file `birds.txt` contains these lines:

```text
2
5
rain
0
7
3
```

then the output is:

```text
$ bash bird_watcher.sh log birds.txt
17 birds in 5 days
```
