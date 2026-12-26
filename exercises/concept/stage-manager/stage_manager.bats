#!/usr/bin/env bats
load bats-extra

setup() {
    unset SHOW CUE BUDGET THEATRE SEATS PROP
}

# Task 1: Check a variable

# bats test_tags=task:1
@test "check reports an exported variable" {
    PROP="skull" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: exported"
}

# bats test_tags=task:1
@test "check reports an exported variable with an empty value" {
    PROP="" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: exported"
}

# bats test_tags=task:1
@test "check reports a shell variable that is not exported" {
    run bash stage_manager.sh check BASH_VERSION
    assert_success
    assert_output "BASH_VERSION: not exported"
}

# bats test_tags=task:1
@test "check reports a variable that does not exist" {
    run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: not exported"
}

# bats test_tags=task:1
@test "check does not confuse a variable with a longer name" {
    PROPS="skull" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: not exported"
}

# Task 2: Announce the show

# bats test_tags=task:2
@test "announce lets the command see the title" {
    run bash stage_manager.sh announce "Hamlet" printenv SHOW
    assert_success
    assert_output "Hamlet"
}

# bats test_tags=task:2
@test "announce keeps titles and arguments containing spaces" {
    run bash stage_manager.sh announce "The  Tempest" bash -c 'echo "$SHOW: $1"' _ "act  one"
    assert_success
    assert_output "The  Tempest: act  one"
}

# Task 3: Give a cue

# bats test_tags=task:3
@test "cue gives the command the name of the cue" {
    run bash stage_manager.sh cue lights printenv CUE
    assert_success
    assert_output $'lights\nafter: none'
}

# bats test_tags=task:3
@test "cue keeps names containing spaces" {
    run bash stage_manager.sh cue "thunder  clap" bash -c 'echo "now: $CUE"'
    assert_success
    assert_output $'now: thunder  clap\nafter: none'
}

# bats test_tags=task:3
@test "cue leaves the script's own CUE unchanged" {
    CUE=house run bash stage_manager.sh cue lights printenv CUE
    assert_success
    assert_output $'lights\nafter: house'
}

# Task 4: Keep the budget private

# bats test_tags=task:4
@test "private hides the budget from the command" {
    BUDGET=500 run bash stage_manager.sh private bash -c 'echo "${BUDGET-hidden}"'
    assert_success
    assert_output $'hidden\nbudget: 500'
}

# bats test_tags=task:4
@test "private works when there is no budget" {
    run bash stage_manager.sh private echo "rehearsal"
    assert_success
    assert_output $'rehearsal\nbudget: none'
}

# Task 5: Load the settings

# bats test_tags=task:5
@test "load passes the settings to the command" {
    local settings="$BATS_TEST_TMPDIR/theatre.env"
    printf '%s\n' 'THEATRE=Globe' 'SEATS=1400' > "$settings"

    run bash stage_manager.sh load "$settings" bash -c 'echo "$THEATRE has $SEATS seats"'
    assert_success
    assert_output "Globe has 1400 seats"
}

# bats test_tags=task:5
@test "load handles spaces in the file name and values" {
    local settings="$BATS_TEST_TMPDIR/the theatre.env"
    printf '%s\n' 'THEATRE="Old  Vic"' 'SEATS=1000' > "$settings"

    run bash stage_manager.sh load "$settings" bash -c 'echo "$THEATRE, $SEATS seats"'
    assert_success
    assert_output "Old  Vic, 1000 seats"
}
