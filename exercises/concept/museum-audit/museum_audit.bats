#!/usr/bin/env bats
load bats-extra

# Task 1: Label an exhibit

# bats test_tags=task:1
@test "label shows the gallery and the item" {
    run bash museum_audit.sh label /museum/egypt/scarab
    assert_success
    assert_output "egypt: scarab"
}

# bats test_tags=task:1
@test "label handles names containing spaces" {
    run bash museum_audit.sh label "/museum/ancient rome/bronze helmet"
    assert_success
    assert_output "ancient rome: bronze helmet"
}

# bats test_tags=task:1
@test "label keeps repeated spaces and glob characters" {
    run bash museum_audit.sh label "/museum/modern  art/untitled *"
    assert_success
    assert_output "modern  art: untitled *"
}

# Task 2: Check a command

# bats test_tags=task:2
@test "check reports a successful command" {
    run bash museum_audit.sh check echo "all cases locked"
    assert_success
    assert_output "OK: all cases locked"
}

# bats test_tags=task:2
@test "check reports a failed command and its exit status" {
    run bash museum_audit.sh check bash -c 'echo "door open"; exit 3'
    assert_success
    assert_output "FAILED (3): door open"
}

# bats test_tags=task:2
@test "check captures both output streams" {
    run bash museum_audit.sh check bash -c 'echo "checking"; echo "alarm offline" >&2; exit 1'
    assert_success
    assert_output $'FAILED (1): checking\nalarm offline'
}

# bats test_tags=task:2
@test "check keeps arguments containing spaces together" {
    run bash museum_audit.sh check printf '[%s]' "two words" "three more words"
    assert_success
    assert_output "OK: [two words][three more words]"
}

# bats test_tags=task:2
@test "check prints the output exactly as it was written" {
    run bash museum_audit.sh check echo "case  * open"
    assert_success
    assert_output "OK: case  * open"
}

# Task 3: Report only the problems

# bats test_tags=task:3
@test "problems reports only the error messages" {
    run bash museum_audit.sh problems bash -c 'echo "lights on"; echo "camera broken" >&2'
    assert_success
    assert_output "Problems: camera broken"
}

# bats test_tags=task:3
@test "problems reports errors from a failing command" {
    run bash museum_audit.sh problems bash -c 'echo "no power" >&2; exit 2'
    assert_success
    assert_output "Problems: no power"
}

# bats test_tags=task:3
@test "problems reports when there are no error messages" {
    run bash museum_audit.sh problems echo "lights on"
    assert_success
    assert_output "No problems"
}

# bats test_tags=task:3
@test "problems prints the error messages exactly as they were written" {
    run bash museum_audit.sh problems bash -c 'echo "case  * open" >&2; echo "  second" >&2'
    assert_success
    assert_output $'Problems: case  * open\n  second'
}

# Task 4: Find the missing items

# bats test_tags=task:4
@test "missing lists catalogued items that are not on the shelf" {
    local catalogue="$BATS_TEST_TMPDIR/catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' vase coin mask amulet > "$catalogue"
    printf '%s\n' mask vase > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output $'amulet\ncoin'
}

# bats test_tags=task:4
@test "missing ignores items that are only on the shelf" {
    local catalogue="$BATS_TEST_TMPDIR/the catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/the shelf.txt"
    printf '%s\n' "jade mask" "clay pot" "gold coin" > "$catalogue"
    printf '%s\n' "gold coin" teapot "jade mask" > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output "clay pot"
}

# bats test_tags=task:4
@test "missing compares whole item names literally" {
    local catalogue="$BATS_TEST_TMPDIR/catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' teapot vases > "$catalogue"
    printf '%s\n' pot "vase." > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output $'teapot\nvases'
}

# bats test_tags=task:4
@test "missing prints nothing when every item is on the shelf" {
    local catalogue="$BATS_TEST_TMPDIR/catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' vase coin mask > "$catalogue"
    printf '%s\n' mask vase > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output "coin"

    printf '%s\n' coin >> "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output ""
}

# Task 5: Count the duplicates

# bats test_tags=task:5
@test "duplicates lists and counts repeated items" {
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' vase "gold coin" mask vase "gold coin" vase > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output $'Duplicate: gold coin\nDuplicate: vase\nDuplicated items: 2'
}

# bats test_tags=task:5
@test "duplicates reports zero when nothing is repeated" {
    local shelf="$BATS_TEST_TMPDIR/the shelf.txt"
    printf '%s\n' vase coin mask > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output "Duplicated items: 0"
}

# bats test_tags=task:5
@test "duplicates prints item names exactly as they are listed" {
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' "old  map *" "old  map *" > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output $'Duplicate: old  map *\nDuplicated items: 1'
}
