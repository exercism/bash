#!/usr/bin/env bats
load bats-extra

# Error handling (tagged task:1 as shared dispatcher checks)

# bats test_tags=task:1
@test "missing command fails with error message" {
    run bash safe_notes.sh
    assert_failure
    assert_output --partial "Error:"
}

# bats test_tags=task:1
@test "unknown command fails with error message" {
    run bash safe_notes.sh nope
    assert_failure
    assert_output --partial "Error:"
}

# Task 1: Protect notes from accidental overwrite

# bats test_tags=task:1
@test "write creates a new file" {
    local note="$BATS_TEST_TMPDIR/note.txt"

    run bash safe_notes.sh write "$note" "first draft"
    assert_success
    assert_output ""
    assert [ -f "$note" ]
    run cat "$note"
    assert_output "first draft"
}

# bats test_tags=task:1
@test "write refuses to overwrite an existing file" {
    local note="$BATS_TEST_TMPDIR/note.txt"
    printf '%s\n' "original" > "$note"

    run bash safe_notes.sh write "$note" "oops"
    assert_failure
    assert_output --partial "cannot overwrite existing file"

    run cat "$note"
    assert_output "original"
}

# bats test_tags=task:1
@test "overwrite replaces an existing file using clobber override" {
    local note="$BATS_TEST_TMPDIR/note.txt"
    printf '%s\n' "original" > "$note"

    run bash safe_notes.sh overwrite "$note" "second draft"
    assert_success
    assert_output ""

    run cat "$note"
    assert_output "second draft"
}

# bats test_tags=task:1
@test "overwrite creates a file if it does not exist" {
    local note="$BATS_TEST_TMPDIR/new_note.txt"

    run bash safe_notes.sh overwrite "$note" "brand new"
    assert_success
    assert_output ""

    run cat "$note"
    assert_output "brand new"
}

# Task 2: List literal glob patterns

# bats test_tags=task:2
@test "patterns splits on whitespace without expanding globs" {
    touch "$BATS_TEST_TMPDIR/alpha.txt" "$BATS_TEST_TMPDIR/beta.txt"
    touch "$BATS_TEST_TMPDIR/file1.log" "$BATS_TEST_TMPDIR/a.md"
    local script="$PWD/safe_notes.sh"

    pushd "$BATS_TEST_TMPDIR" > /dev/null
    run bash "$script" patterns "*.txt file?.log [abc].md"
    popd > /dev/null

    assert_success
    assert_output $'*.txt\nfile?.log\n[abc].md'
}

# bats test_tags=task:2
@test "patterns handles extra whitespace between tokens" {
    run bash safe_notes.sh patterns "  *.sh   README*  "
    assert_success
    assert_output $'*.sh\nREADME*'
}

# Task 3: Prepend a header using positional parameters

# bats test_tags=task:3
@test "prepend inserts header before existing lines" {
    run bash safe_notes.sh prepend "Shopping" milk eggs bread
    assert_success
    assert_output $'NOTE: Shopping\nmilk\neggs\nbread'
}

# bats test_tags=task:3
@test "prepend works with no body lines" {
    run bash safe_notes.sh prepend "Empty"
    assert_success
    assert_output "NOTE: Empty"
}

# bats test_tags=task:3
@test "prepend preserves spaces inside lines" {
    run bash safe_notes.sh prepend "Todo" "buy coffee" "walk the dog"
    assert_success
    assert_output $'NOTE: Todo\nbuy coffee\nwalk the dog'
}

# Task 4: Trace a command with set -x

# bats test_tags=task:4
@test "trace prints PS4 trace lines and formatted output" {
    run bash safe_notes.sh trace status ok
    assert_success
    assert_line --index 0 "+ trace: printf '%s=%s\n' status ok"
    assert_line --index 1 "status=ok"
    assert_line --index 2 "+ trace: set +x"
}

# bats test_tags=task:4
@test "trace quotes values containing spaces" {
    run bash safe_notes.sh trace greeting "hello world"
    assert_success
    assert_line --index 0 "+ trace: printf '%s=%s\n' greeting 'hello world'"
    assert_line --index 1 "greeting=hello world"
    assert_line --index 2 "+ trace: set +x"
}

# Task 5: Check and disable active option flags

# bats test_tags=task:5
@test "disable reports when option is already off" {
    run bash safe_notes.sh disable f
    assert_success
    assert_output "already off: f"
}

# bats test_tags=task:5
@test "disable turns off f when bash was started with -f" {
    run bash -f safe_notes.sh disable f
    assert_success
    assert_output "disabled: f"
}

# bats test_tags=task:5
@test "disable turns off C when bash was started with -C" {
    run bash -C safe_notes.sh disable C
    assert_success
    assert_output "disabled: C"
}

# bats test_tags=task:5
@test "disable turns off e and reports u already off" {
    run bash -e safe_notes.sh disable e
    assert_success
    assert_output "disabled: e"

    run bash -e safe_notes.sh disable u
    assert_success
    assert_output "already off: u"
}

# bats test_tags=task:5
@test "disable turns off u when bash was started with -u" {
    run bash -u safe_notes.sh disable u
    assert_success
    assert_output "disabled: u"
}

# bats test_tags=task:5
@test "disable rejects unsupported option" {
    run bash safe_notes.sh disable z
    assert_failure
    assert_output "Error: unsupported option -z"
}

# bats test_tags=task:5
@test "disable rejects empty and multi-character options" {
    run bash safe_notes.sh disable ""
    assert_failure
    assert_output "Error: unsupported option -"

    run bash safe_notes.sh disable ef
    assert_failure
    assert_output "Error: unsupported option -ef"
}

make_exit_script() {
    local path=$1
    local code=$2
    cat > "$path" <<END_HELPER
#!/usr/bin/env bash
exit $code
END_HELPER
    chmod +x "$path"
}

# Task 6: Handle failing commands under set -e

# bats test_tags=task:6
@test "check continues processing after helper exits non-zero" {
    local helper="$BATS_TEST_TMPDIR/check_note.sh"
    cat > "$helper" <<'END_HELPER'
#!/usr/bin/env bash
[[ $1 != bad* ]]
END_HELPER
    chmod +x "$helper"

    run bash safe_notes.sh check "$helper" good bad1 also-good bad2
    assert_success
    assert_output $'ok: good\nfail: bad1\nok: also-good\nfail: bad2'
}

# bats test_tags=task:6
@test "check handles all passing arguments" {
    local helper="$BATS_TEST_TMPDIR/always_ok.sh"
    make_exit_script "$helper" 0

    run bash safe_notes.sh check "$helper" alpha beta
    assert_success
    assert_output $'ok: alpha\nok: beta'
}

# bats test_tags=task:6
@test "check handles all failing arguments" {
    local helper="$BATS_TEST_TMPDIR/always_fail.sh"
    make_exit_script "$helper" 2

    run bash safe_notes.sh check "$helper" one two
    assert_success
    assert_output $'fail: one\nfail: two'
}

# bats test_tags=task:6
@test "check handles zero arguments and arguments with spaces" {
    local helper="$BATS_TEST_TMPDIR/always_ok.sh"
    make_exit_script "$helper" 0

    run bash safe_notes.sh check "$helper"
    assert_success
    assert_output ""

    run bash safe_notes.sh check "$helper" "good note"
    assert_success
    assert_output "ok: good note"
}

# Task 7: Propagate pipeline failures with set -o pipefail

# bats test_tags=task:7
@test "pipe succeeds when both stages succeed" {
    local first="$BATS_TEST_TMPDIR/first.sh"
    local second="$BATS_TEST_TMPDIR/second.sh"
    make_exit_script "$first" 0
    make_exit_script "$second" 0

    run bash safe_notes.sh pipe "$first" "$second"
    assert_success
}

# bats test_tags=task:7
@test "pipe reports failure from the first stage" {
    local first="$BATS_TEST_TMPDIR/first.sh"
    local second="$BATS_TEST_TMPDIR/second.sh"
    make_exit_script "$first" 2
    make_exit_script "$second" 0

    run bash safe_notes.sh pipe "$first" "$second"
    assert_failure 2
}

# bats test_tags=task:7
@test "pipe reports the last non-zero exit status" {
    local first="$BATS_TEST_TMPDIR/first.sh"
    local second="$BATS_TEST_TMPDIR/second.sh"
    make_exit_script "$first" 3
    make_exit_script "$second" 1

    run bash safe_notes.sh pipe "$first" "$second"
    assert_failure 1
}

# bats test_tags=task:7
@test "pipe reports failure from the second stage" {
    local first="$BATS_TEST_TMPDIR/first.sh"
    local second="$BATS_TEST_TMPDIR/second.sh"
    make_exit_script "$first" 0
    make_exit_script "$second" 4

    run bash safe_notes.sh pipe "$first" "$second"
    assert_failure 4
}
