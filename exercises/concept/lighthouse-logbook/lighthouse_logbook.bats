#!/usr/bin/env bats
load bats-extra

setup() {
    logbook="$BATS_TEST_TMPDIR/log book.txt"
    broadcast_file="$BATS_TEST_TMPDIR/radio copy.txt"
    report="$BATS_TEST_TMPDIR/daily report.txt"
    faults="$BATS_TEST_TMPDIR/fault list.txt"
    transcript="$BATS_TEST_TMPDIR/lamp transcript.txt"
    north="$BATS_TEST_TMPDIR/north station.txt"
    south="$BATS_TEST_TMPDIR/south station.txt"
    echo 'north: all clear' > "$north"
    echo 'south: heavy fog' > "$south"
}

# A pretend piece of equipment that writes to both stdout and stderr.
lamp_test='echo "lamp on"; echo "bulb is flickering" >&2; echo "lamp off"'

# bats test_tags=task:1
test_new_day_creates_the_logbook() { # @test
    run bash lighthouse_logbook.sh new-day "$logbook" '12 March'

    assert_success
    assert_output ''
    run cat "$logbook"
    assert_output 'Log for 12 March'
}

# bats test_tags=task:1
test_new_day_replaces_an_old_logbook() { # @test
    printf '%s\n' 'Log for 11 March' 'calm seas' > "$logbook"

    run bash lighthouse_logbook.sh new-day "$logbook" '12 March'

    assert_success
    assert_output ''
    run cat "$logbook"
    assert_output 'Log for 12 March'
}

# bats test_tags=task:2
test_record_adds_an_entry_to_the_end() { # @test
    echo 'Log for 12 March' > "$logbook"

    run bash lighthouse_logbook.sh record "$logbook" 'ship sighted to the east'

    assert_success
    assert_output ''
    run cat "$logbook"
    assert_output $'Log for 12 March\nship sighted to the east'
}

# bats test_tags=task:2
test_record_keeps_earlier_entries_and_spacing() { # @test
    bash lighthouse_logbook.sh record "$logbook" 'wind  rising'
    bash lighthouse_logbook.sh record "$logbook" '* lamp lit *'

    run cat "$logbook"
    assert_output $'wind  rising\n* lamp lit *'
}

# bats test_tags=task:3
test_broadcast_writes_the_text_in_uppercase() { # @test
    printf '%s\n' 'Log for 12 March' 'ship sighted' > "$logbook"
    echo 'old broadcast' > "$broadcast_file"

    run bash lighthouse_logbook.sh broadcast "$logbook" "$broadcast_file"

    assert_success
    assert_output ''
    run cat "$broadcast_file"
    assert_output $'LOG FOR 12 MARCH\nSHIP SIGHTED'
    run cat "$logbook"
    assert_output $'Log for 12 March\nship sighted'
}

# bats test_tags=task:4
test_collect_writes_the_station_files_to_the_report() { # @test
    echo 'old report' > "$report"

    run bash lighthouse_logbook.sh collect "$report" "$faults" "$north" "$south"

    assert_success
    assert_output ''
    run cat "$report"
    assert_output $'north: all clear\nsouth: heavy fog'
    run cat "$faults"
    assert_output ''
}

# bats test_tags=task:4
test_collect_adds_errors_to_the_faults_file() { # @test
    echo 'earlier fault' > "$faults"

    run bash lighthouse_logbook.sh collect "$report" "$faults" \
        "$north" "$BATS_TEST_TMPDIR/west station.txt" "$south"

    assert_output ''
    run cat "$report"
    assert_output $'north: all clear\nsouth: heavy fog'
    run cat "$faults"
    assert_line --index 0 'earlier fault'
    assert_line --index 1 --partial 'west station.txt'
}

# bats test_tags=task:5
test_inspect_writes_output_and_errors_to_the_transcript() { # @test
    echo 'old transcript' > "$transcript"

    run bash lighthouse_logbook.sh inspect "$transcript" bash -c "$lamp_test"

    assert_success
    assert_output ''
    run cat "$transcript"
    assert_output $'lamp on\nbulb is flickering\nlamp off'
}

# bats test_tags=task:6
test_quiet_hides_error_messages() { # @test
    run bash lighthouse_logbook.sh quiet bash -c "$lamp_test"

    assert_success
    assert_output $'lamp on\nlamp off'
}

# bats test_tags=task:6
test_quiet_keeps_arguments_intact() { # @test
    run bash lighthouse_logbook.sh quiet printf '<%s>\n' 'fog horn' '*'

    assert_success
    assert_output $'<fog horn>\n<*>'
}

# bats test_tags=task:7
test_alarm_writes_nothing_to_stdout() { # @test
    run bash -c 'bash lighthouse_logbook.sh alarm "lamp has failed" 2> /dev/null'

    assert_success
    assert_output ''
}

# bats test_tags=task:7
test_alarm_writes_the_message_to_stderr() { # @test
    run bash -c 'bash lighthouse_logbook.sh alarm "fog  *  bank" 2>&1 > /dev/null'

    assert_success
    assert_output 'ALARM: fog  *  bank'
}
