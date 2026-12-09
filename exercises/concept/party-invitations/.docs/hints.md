# Hints

## General

- Read about [here documents][here-documents] and [here strings][here-strings] in the bash manual.
- The `cat` command prints whatever it reads from standard input.
- The line that ends a here document must contain only the delimiter, with no spaces or tabs before or after it.
  That means it cannot be indented, even inside a `case` command.
- Any indentation of the lines inside a here document becomes part of the text.

## 1. Print the poster

- A here document can give all the lines of the poster to a single command.

## 2. Write a personal invitation

- Variables are expanded inside a here document, including `$1`, `$2` and `$3`.
- A blank line inside a here document is printed as a blank line.

## 3. Print the reply template

- Look at how to stop bash from expanding anything inside a here document.
- The change is made to the delimiter, only where the here document starts.

## 4. Save the directions

- A command that reads a here document can have its output redirected too.
- Both redirections go on the line where the here document starts.

## 5. Cheer for a reply

- A here string uses `<<<`, followed by one string.
  Quote a variable to keep it as it is.
- `tr` takes two sets of characters, and replaces characters from the first set with those in the second.
  The sets can be ranges or character classes, such as the ones for lowercase and uppercase letters.

[here-documents]: https://www.gnu.org/software/bash/manual/bash.html#Here-Documents
[here-strings]: https://www.gnu.org/software/bash/manual/bash.html#Here-Strings
