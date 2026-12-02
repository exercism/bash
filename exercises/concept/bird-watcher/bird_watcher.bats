#!/usr/bin/env bats
load bats-extra

# bats test_tags=task:1
test_total_of_several_days() { # @test
    run bash bird_watcher.sh total 2 5 0 7 4

    assert_success
    assert_output '18'
}

# bats test_tags=task:1
test_total_of_two_weeks() { # @test
    run bash bird_watcher.sh total 2 5 0 7 4 1 3 0 2 5 0 1 3 1

    assert_success
    assert_output '34'
}

# bats test_tags=task:1
test_total_of_one_day() { # @test
    run bash bird_watcher.sh total 12

    assert_success
    assert_output '12'
}

# bats test_tags=task:1
test_total_of_no_days() { # @test
    run bash bird_watcher.sh total

    assert_success
    assert_output '0'
}

# bats test_tags=task:2
test_quiet_day_in_the_middle() { # @test
    run bash bird_watcher.sh quiet-day 2 5 0 7 4

    assert_success
    assert_output '3'
}

# bats test_tags=task:2
test_only_the_first_quiet_day_is_reported() { # @test
    run bash bird_watcher.sh quiet-day 4 0 3 0 0

    assert_success
    assert_output '2'
}

# bats test_tags=task:2
test_quiet_first_day() { # @test
    run bash bird_watcher.sh quiet-day 0 1 2

    assert_success
    assert_output '1'
}

# bats test_tags=task:2
test_no_quiet_day() { # @test
    run bash bird_watcher.sh quiet-day 10 20 3

    assert_success
    assert_output 'none'
}

# bats test_tags=task:3
test_chart_of_a_few_birds() { # @test
    run bash bird_watcher.sh chart 3

    assert_success
    assert_output '***'
}

# bats test_tags=task:3
test_chart_of_many_birds() { # @test
    run bash bird_watcher.sh chart 12

    assert_success
    assert_output '************'
}

# bats test_tags=task:3
test_chart_of_no_birds() { # @test
    run bash bird_watcher.sh chart 0

    assert_success
    assert_output ''
}

# bats test_tags=task:4
test_goal_passed_on_the_fourth_day() { # @test
    run bash bird_watcher.sh goal 10 2

    assert_success
    assert_output '4'
}

# bats test_tags=task:4
test_goal_reached_exactly() { # @test
    run bash bird_watcher.sh goal 15 1

    assert_success
    assert_output '5'
}

# bats test_tags=task:4
test_goal_reached_on_the_first_day() { # @test
    run bash bird_watcher.sh goal 3 8

    assert_success
    assert_output '1'
}

# bats test_tags=task:4
test_goal_of_zero_birds() { # @test
    run bash bird_watcher.sh goal 0 5

    assert_success
    assert_output '0'
}

# bats test_tags=task:4
test_goal_with_no_birds_on_the_first_day() { # @test
    run bash bird_watcher.sh goal 3 0

    assert_success
    assert_output '3'
}

# bats test_tags=task:4
test_large_goal() { # @test
    run bash bird_watcher.sh goal 100 1

    assert_success
    assert_output '14'
}

# bats test_tags=task:5
test_log_of_counts() { # @test
    local log="${BATS_TEST_TMPDIR}/birds.txt"
    printf '%s\n' 2 5 0 7 3 > "$log"

    run bash bird_watcher.sh log "$log"

    assert_success
    assert_output '17 birds in 5 days'
}

# bats test_tags=task:5
test_log_skips_rainy_days() { # @test
    local log="${BATS_TEST_TMPDIR}/birds.txt"
    printf '%s\n' rain 4 rain rain 6 rain > "$log"

    run bash bird_watcher.sh log "$log"

    assert_success
    assert_output '10 birds in 2 days'
}

# bats test_tags=task:5
test_log_without_a_final_newline() { # @test
    local log="${BATS_TEST_TMPDIR}/birds.txt"
    printf '3\nrain\n8' > "$log"

    run bash bird_watcher.sh log "$log"

    assert_success
    assert_output '11 birds in 2 days'
}

# bats test_tags=task:5
test_log_file_name_with_spaces() { # @test
    local log="${BATS_TEST_TMPDIR}/my bird log.txt"
    printf '%s\n' 1 2 > "$log"

    run bash bird_watcher.sh log "$log"

    assert_success
    assert_output '3 birds in 2 days'
}

# bats test_tags=task:5
test_empty_log() { # @test
    local log="${BATS_TEST_TMPDIR}/birds.txt"
    : > "$log"

    run bash bird_watcher.sh log "$log"

    assert_success
    assert_output '0 birds in 0 days'
}
