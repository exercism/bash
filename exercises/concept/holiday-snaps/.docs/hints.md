# Hints

## General

- Every task can be done with [parameter expansion][parameter-expansion], without running other programs.
- Quote your expansions: names may contain spaces.

## 1. Find the title of a photo

- Remove the directories first, then remove the extension from what is left.
- One form removes a match from the start of a value, and another removes a match from the end.
  Consider whether you need the shortest or the longest match.

## 2. Tidy up a file name

- Make the changes one step at a time, saving the result in a variable.
- There are expansions that change the case of letters: one symbol changes only the first letter, and a doubled symbol changes them all.
- Search and replace can change every match, or only a match at the end of the value.
- Think about which change to make first, given that the extension may be in uppercase.

## 3. Find when a photo was taken

- Remove what comes before the date, and then what comes after it.
- There is an expansion that gives the length of a value.
- Substring expansion takes a position and a length, and positions start at 0.

## 4. Write a caption

- One expansion supplies a default for a value that is unset or empty.
- Another expansion produces text only when a variable has a value.
- You cannot apply two expansions at once, so store the place in a variable before changing its case.

## 5. Remove a tag

- Remove the tag as a prefix of the file name.
  When the pattern does not match at the start, the value is left unchanged.
- Characters in a pattern that comes from a variable act as wildcards, unless the variable is quoted.

## 6. Put a photo in an album

- One expansion prints an error message and stops the script when a value is unset or empty.

[parameter-expansion]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
