#!/usr/bin/env bats
load bats-extra

setup() {
    BUSY_LOG=$BATS_TEST_TMPDIR/busy.log
    CRITICAL_LOG=$BATS_TEST_TMPDIR/critical.log
    QUIET_LOG=$BATS_TEST_TMPDIR/quiet.log

    cat > "$BUSY_LOG" << 'END'
2024-03-01 08:00:01 INFO web request served
2024-03-01 08:00:05 ERROR db connection lost
2024-03-01 08:01:10 INFO web request served
2024-03-01 08:02:30 WARN cache entry expired
2024-03-01 08:03:00 ERROR web timeout waiting for upstream
2024-03-01 08:03:15 INFO db reconnected
2024-03-01 08:04:00 ERROR db query failed
2024-03-01 08:05:00 INFO web request served
2024-03-01 08:06:00 ERROR cache eviction failed
2024-03-01 08:07:00 INFO web request served
END

    cat > "$CRITICAL_LOG" << 'END'
2024-03-02 21:00:00 INFO web request served
2024-03-02 21:00:09 CRITICAL db disk is full
2024-03-02 21:00:10 ERROR web request failed
2024-03-02 21:00:11 ERROR db replica lagging
END

    cat > "$QUIET_LOG" << 'END'
2024-03-03 12:00:00 INFO web request served
2024-03-03 12:00:30 WARN cache entry expired
2024-03-03 12:01:00 INFO web request served
END
}

# bats test_tags=task:1
test_error_sources_lists_each_source_once_in_order() { # @test
    run bash log_analyzer.sh error-sources "$BUSY_LOG"

    assert_success
    assert_output $'cache\ndb\nweb'
}

# bats test_tags=task:1
test_error_sources_ignores_other_levels() { # @test
    run bash log_analyzer.sh error-sources "$CRITICAL_LOG"

    assert_success
    assert_output $'db\nweb'
}

# bats test_tags=task:1
test_error_sources_without_errors() { # @test
    run bash log_analyzer.sh error-sources "$QUIET_LOG"

    assert_success
    assert_output ''
}

# bats test_tags=task:1
test_error_sources_with_spaces_in_the_file_name() { # @test
    local dir="$BATS_TEST_TMPDIR/my logs"
    mkdir "$dir"
    cp "$BUSY_LOG" "$dir/busy log.log"

    run bash log_analyzer.sh error-sources "$dir/busy log.log"

    assert_success
    assert_output $'cache\ndb\nweb'
}

# bats test_tags=task:2
test_common_level_in_busy_log() { # @test
    run bash log_analyzer.sh common-level "$BUSY_LOG"

    assert_success
    assert_output 'INFO'
}

# bats test_tags=task:2
test_common_level_in_critical_log() { # @test
    run bash log_analyzer.sh common-level "$CRITICAL_LOG"

    assert_success
    assert_output 'ERROR'
}

# bats test_tags=task:3
test_recent_errors_last_one() { # @test
    run bash log_analyzer.sh recent-errors "$BUSY_LOG" 1

    assert_success
    assert_output 'cache eviction failed'
}

# bats test_tags=task:3
test_recent_errors_last_two() { # @test
    run bash log_analyzer.sh recent-errors "$BUSY_LOG" 2

    assert_success
    assert_output $'db query failed\ncache eviction failed'
}

# bats test_tags=task:3
test_recent_errors_more_than_there_are() { # @test
    run bash log_analyzer.sh recent-errors "$BUSY_LOG" 10

    assert_success
    assert_output $'db connection lost\nweb timeout waiting for upstream\ndb query failed\ncache eviction failed'
}

# bats test_tags=task:4
test_alert_when_critical() { # @test
    run bash log_analyzer.sh alert "$CRITICAL_LOG"

    assert_success
    assert_output 'page the on-call engineer'
}

# bats test_tags=task:4
test_alert_when_only_errors() { # @test
    run bash log_analyzer.sh alert "$BUSY_LOG"

    assert_success
    assert_output ''
}

# bats test_tags=task:4
test_alert_when_quiet() { # @test
    run bash log_analyzer.sh alert "$QUIET_LOG"

    assert_success
    assert_output ''
}

# bats test_tags=task:5
test_check_with_errors() { # @test
    run bash log_analyzer.sh check "$BUSY_LOG"

    assert_failure 1
    assert_output 'problems found'
}

# bats test_tags=task:5
test_check_with_critical() { # @test
    run bash log_analyzer.sh check "$CRITICAL_LOG"

    assert_failure 1
    assert_output 'problems found'
}

# bats test_tags=task:5
test_check_when_quiet() { # @test
    run bash log_analyzer.sh check "$QUIET_LOG"

    assert_success
    assert_output ''
}
