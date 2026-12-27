#!/usr/bin/env bats
load bats-extra

# Task 1: Label an exhibit

# bats test_tags=task:1
test_label_shows_the_gallery_and_the_item() { # @test
    run bash museum_audit.sh label /museum/egypt/scarab
    assert_success
    assert_output "egypt: scarab"
}

# bats test_tags=task:1
test_label_handles_names_containing_spaces() { # @test
    run bash museum_audit.sh label "/museum/ancient rome/bronze helmet"
    assert_success
    assert_output "ancient rome: bronze helmet"
}

# bats test_tags=task:1
test_label_keeps_repeated_spaces_and_glob_characters() { # @test
    run bash museum_audit.sh label "/museum/modern  art/untitled *"
    assert_success
    assert_output "modern  art: untitled *"
}

# Task 2: Check a command

# bats test_tags=task:2
test_check_reports_a_successful_command() { # @test
    run bash museum_audit.sh check echo "all cases locked"
    assert_success
    assert_output "OK: all cases locked"
}

# bats test_tags=task:2
test_check_reports_a_failed_command_and_its_exit_status() { # @test
    run bash museum_audit.sh check bash -c 'echo "door open"; exit 3'
    assert_success
    assert_output "FAILED (3): door open"
}

# bats test_tags=task:2
test_check_captures_both_output_streams() { # @test
    run bash museum_audit.sh check bash -c 'echo "checking"; echo "alarm offline" >&2; exit 1'
    assert_success
    assert_output $'FAILED (1): checking\nalarm offline'
}

# bats test_tags=task:2
test_check_keeps_arguments_containing_spaces_together() { # @test
    run bash museum_audit.sh check printf '[%s]' "two words" "three more words"
    assert_success
    assert_output "OK: [two words][three more words]"
}

# bats test_tags=task:2
test_check_prints_the_output_exactly_as_it_was_written() { # @test
    run bash museum_audit.sh check echo "case  * open"
    assert_success
    assert_output "OK: case  * open"
}

# Task 3: Report only the problems

# bats test_tags=task:3
test_problems_reports_only_the_error_messages() { # @test
    run bash museum_audit.sh problems bash -c 'echo "lights on"; echo "camera broken" >&2'
    assert_success
    assert_output "Problems: camera broken"
}

# bats test_tags=task:3
test_problems_reports_errors_from_a_failing_command() { # @test
    run bash museum_audit.sh problems bash -c 'echo "no power" >&2; exit 2'
    assert_success
    assert_output "Problems: no power"
}

# bats test_tags=task:3
test_problems_reports_when_there_are_no_error_messages() { # @test
    run bash museum_audit.sh problems echo "lights on"
    assert_success
    assert_output "No problems"
}

# bats test_tags=task:3
test_problems_prints_the_error_messages_exactly_as_they_were_written() { # @test
    run bash museum_audit.sh problems bash -c 'echo "case  * open" >&2; echo "  second" >&2'
    assert_success
    assert_output $'Problems: case  * open\n  second'
}

# Task 4: Find the missing items

# bats test_tags=task:4
test_missing_lists_catalogued_items_that_are_not_on_the_shelf() { # @test
    local catalogue="$BATS_TEST_TMPDIR/catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' vase coin mask amulet > "$catalogue"
    printf '%s\n' mask vase > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output $'amulet\ncoin'
}

# bats test_tags=task:4
test_missing_ignores_items_that_are_only_on_the_shelf() { # @test
    local catalogue="$BATS_TEST_TMPDIR/the catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/the shelf.txt"
    printf '%s\n' "jade mask" "clay pot" "gold coin" > "$catalogue"
    printf '%s\n' "gold coin" teapot "jade mask" > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output "clay pot"
}

# bats test_tags=task:4
test_missing_compares_whole_item_names_literally() { # @test
    local catalogue="$BATS_TEST_TMPDIR/catalogue.txt"
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' teapot vases > "$catalogue"
    printf '%s\n' pot "vase." > "$shelf"

    run bash museum_audit.sh missing "$catalogue" "$shelf"
    assert_success
    assert_output $'teapot\nvases'
}

# bats test_tags=task:4
test_missing_prints_nothing_when_every_item_is_on_the_shelf() { # @test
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
test_duplicates_lists_and_counts_repeated_items() { # @test
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' vase "gold coin" mask vase "gold coin" vase > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output $'Duplicate: gold coin\nDuplicate: vase\nDuplicated items: 2'
}

# bats test_tags=task:5
test_duplicates_reports_zero_when_nothing_is_repeated() { # @test
    local shelf="$BATS_TEST_TMPDIR/the shelf.txt"
    printf '%s\n' vase coin mask > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output "Duplicated items: 0"
}

# bats test_tags=task:5
test_duplicates_prints_item_names_exactly_as_they_are_listed() { # @test
    local shelf="$BATS_TEST_TMPDIR/shelf.txt"
    printf '%s\n' "old  map *" "old  map *" > "$shelf"

    run bash museum_audit.sh duplicates "$shelf"
    assert_success
    assert_output $'Duplicate: old  map *\nDuplicated items: 1'
}
