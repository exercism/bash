# Debugging with `bats`

When you run Bash track tests with [Bats](https://github.com/bats-core/bats-core), Bats captures both STDOUT and STDERR for output assertions.

If you want to print debug output without affecting the test result, write it to file descriptor (fd) 3.

```bash
echo 'debug message' >&3
```

Bats shows output written to fd 3 during the test run, but it does not include that output in assertions such as `assert_output`.

Typically, while debugging, you want to inspect the contents of variables.
Use the [`declare` builtin][declare] with the `-p` option.

```bash
item=shirt
declare -A details=([color]=blue [size]=medium [quantity]=100)
# and then, to inspect them:
declare -p item details >&3
```

That will show you:

```bash
declare -- item="shirt"
declare -A details=([quantity]="100" [color]="blue" [size]="medium" )
```

## Finding your debug output

### Locally

When running `bats` in your terminal, fd 3 output is printed directly in the test output during the run:

```none
$ bats hello_world.bats
hello_world.bats
 ✓ Say Hi!
debug message
1 test, 0 failures
```

### Exercism online editor

When you run tests in the Exercism online editor, the test runner captures output written to fd 3 and includes it in the test output for each test in the test results panel.

[declare]: https://www.gnu.org/software/bash/manual/bash.html#index-declare
