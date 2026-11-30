# Advanced Globbing

(Note this material is for a future concept)

## Character Sets

There are lots of details about character sets in glob patterns.

* `[abc]` matches exactly one character that is either an `a` or a `b` or a `c`.
    * to include a literal close bracket in the expression, make it the first character after the opening bracket (after an optional `^`)
        * `[][]` is a character set that will match either a close or an open bracket.
        * or escape it with a backslash: `[[\]]`
* `[x-y]` matches exactly one character that is in the _range_ from `x` to `y`
    * to include a literal hyphen character in a character set, it must be either the first character after the opening bracket (after an optional `^`) or the last character before the closing bracket.
        * `[-xy]` or `[xy-]` each match exactly one character that is an `-` or a `x` or a `y`
        * or escape it with a backslash: `[x\-y]`
    * multiple ranges can be specified, for example `[0-9A-Fa-f]` matches a hexadecimal digit
* `[^abc]` matches exactly one character that is **NOT** an `a` or a `b` or a `c`,
* `[^x-y]` matches exactly one character that is **NOT** in the range from `x` to `y`
* `[[:character_class:]]` matches one character that is in the named "character_class"
    * the available character classes are:
        * `lower` -- lowercase letters
        * `upper` -- uppercase letters
        * `alpha` -- letters
        * `digit` -- digits
        * `alnum` -- letters and digits
        * `space` -- whitespace
        * `blank` -- horizontal whitespace (space and tab)
        * `xdigit` -- hexadecimal digits
        * `word` -- characters allowed in an identifier (letters, numbers, underscore)
        * `punct` -- punctuation
        * `cntrl` -- control characters
        * `graph` -- "visible" characters
        * `print` -- visible characters plus space
    * they can be combined:
        * the `[[:alpha:]]` class consists of `[[:lower:][:upper:]]`
        * the `[[:alnum:]]` class consists of `[[:alpha:][:digit:]]`
        * the `[[:word:]]` class consists of `[[:alnum:]_]`
        * underscore (octal 137) is both `[[:word:]]` and `[[:punct:]]`
        * the `[[:graph:]]` class consists of `[[:alnum:][:punct:]]`
        * the `[[:print:]]` class consists of `[[:graph:] ]` -- just space (octal 040) not any other whitespace.

## Glob Patterns Are Not Regular Expressions

Glob patterns **are not** regular expressions.

A glob pattern must match the _entire_ filename, but a regular expression can match only part of a string.
For example, the glob `a` matches only a file named exactly `a`, while the regex `a` matches any string that contains an `a`.
To get the same result with a glob, use `*a*`.

* match exactly one character
   * regex `.`
   * glob `?`
* match zero or more characters
   * regex `.*`
   * glob `*`
        * the glob pattern `.*` means "match a filename where the first character is a literal dot followed by zero or more of any characters".
* match one or more characters
   * regex `.+`
   * glob `?*`
* regex character sets and glob character sets act the same way.

## Extended Patterns

Bash provides [extended patterns][extended-patterns] that are closer to regular expressions.

[extended-patterns]: https://www.gnu.org/software/bash/manual/bash.html#Pattern-Matching
