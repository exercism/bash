#!/usr/bin/env bats
load bats-extra

setup() {
    unset SHOW CUE BUDGET THEATRE SEATS PROP
}

# Task 1: Check a variable

# bats test_tags=task:1
test_check_reports_an_exported_variable() { # @test
    PROP="skull" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: exported"
}

# bats test_tags=task:1
test_check_reports_an_exported_variable_with_an_empty_value() { # @test
    PROP="" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: exported"
}

# bats test_tags=task:1
test_check_reports_a_shell_variable_that_is_not_exported() { # @test
    run bash stage_manager.sh check BASH_VERSION
    assert_success
    assert_output "BASH_VERSION: not exported"
}

# bats test_tags=task:1
test_check_reports_a_variable_that_does_not_exist() { # @test
    run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: not exported"
}

# bats test_tags=task:1
test_check_does_not_confuse_a_variable_with_a_longer_name() { # @test
    PROPS="skull" run bash stage_manager.sh check PROP
    assert_success
    assert_output "PROP: not exported"
}

# Task 2: Announce the show

# bats test_tags=task:2
test_announce_lets_the_command_see_the_title() { # @test
    run bash stage_manager.sh announce "Hamlet" printenv SHOW
    assert_success
    assert_output "Hamlet"
}

# bats test_tags=task:2
test_announce_keeps_titles_and_arguments_containing_spaces() { # @test
    run bash stage_manager.sh announce "The  Tempest" bash -c 'echo "$SHOW: $1"' _ "act  one"
    assert_success
    assert_output "The  Tempest: act  one"
}

# Task 3: Give a cue

# bats test_tags=task:3
test_cue_gives_the_command_the_name_of_the_cue() { # @test
    run bash stage_manager.sh cue lights printenv CUE
    assert_success
    assert_output $'lights\nafter: none'
}

# bats test_tags=task:3
test_cue_keeps_names_containing_spaces() { # @test
    run bash stage_manager.sh cue "thunder  clap" bash -c 'echo "now: $CUE"'
    assert_success
    assert_output $'now: thunder  clap\nafter: none'
}

# bats test_tags=task:3
test_cue_leaves_the_scripts_own_CUE_unchanged() { # @test
    CUE=house run bash stage_manager.sh cue lights printenv CUE
    assert_success
    assert_output $'lights\nafter: house'
}

# Task 4: Keep the budget private

# bats test_tags=task:4
test_private_hides_the_budget_from_the_command() { # @test
    BUDGET=500 run bash stage_manager.sh private bash -c 'echo "${BUDGET-hidden}"'
    assert_success
    assert_output $'hidden\nbudget: 500'
}

# bats test_tags=task:4
test_private_works_when_there_is_no_budget() { # @test
    run bash stage_manager.sh private echo "rehearsal"
    assert_success
    assert_output $'rehearsal\nbudget: none'
}

# Task 5: Load the settings

# bats test_tags=task:5
test_load_passes_the_settings_to_the_command() { # @test
    local settings="$BATS_TEST_TMPDIR/theatre.env"
    printf '%s\n' 'THEATRE=Globe' 'SEATS=1400' > "$settings"

    run bash stage_manager.sh load "$settings" bash -c 'echo "$THEATRE has $SEATS seats"'
    assert_success
    assert_output "Globe has 1400 seats"
}

# bats test_tags=task:5
test_load_handles_spaces_in_the_file_name_and_values() { # @test
    local settings="$BATS_TEST_TMPDIR/the theatre.env"
    printf '%s\n' 'THEATRE="Old  Vic"' 'SEATS=1000' > "$settings"

    run bash stage_manager.sh load "$settings" bash -c 'echo "$THEATRE, $SEATS seats"'
    assert_success
    assert_output "Old  Vic, 1000 seats"
}
