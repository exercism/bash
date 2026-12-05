# Hints

## General

- Read about [looping constructs][looping-constructs] in the bash manual, or the track's looping concept page.
- Add to a number with [arithmetic expansion][arithmetic]: `total=$(( total + 1 ))`.
- Set your totals and counters to their starting values before a loop begins.
- Quote your parameter expansions: `"$@"`.

## 1. Count all the birds

- Use a [`for` loop][looping-constructs] to visit each of the `"$@"` arguments.
- Add each count to a total, then print the total after the loop.

## 2. Find the first quiet day

- Keep track of the day number while you loop over the counts.
- Compare numbers for equality with `==` inside `(( ... ))`.
- Use [`break`][builtins] to leave the loop early.
- Before the loop, store the answer to print if there is no quiet day.

## 3. Draw a bar of a chart

- An [arithmetic `for` loop][looping-constructs] can repeat commands a given number of times.
- Build up the stars in a variable, adding one each time around the loop.
- Print the variable after the loop, inside double quotes.

## 4. Predict when you will reach your goal

- You don't know in advance how many days you need, so use a [`while` loop][looping-constructs].
- The condition can be an arithmetic comparison: `(( ... ))`.
- Each time around the loop, update the total, the number of birds, and the number of days.

## 5. Summarize your log file

- Read the file line by line with a `while` loop and the `read` command, and redirect the file into the loop.
- A last line without a newline needs an extra check in the loop condition: see "Reading the Lines of a File" in the introduction.
- Use [`continue`][builtins] to skip a rainy day.

[looping-constructs]: https://www.gnu.org/software/bash/manual/bash.html#Looping-Constructs
[builtins]: https://www.gnu.org/software/bash/manual/bash.html#Bourne-Shell-Builtins
[arithmetic]: https://www.gnu.org/software/bash/manual/bash.html#Arithmetic-Expansion
