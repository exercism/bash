#!/usr/bin/env bats
load bats-extra

setup() {
    directions_file="$BATS_TEST_TMPDIR/directions for Maya.txt"
}

# bats test_tags=task:1
test_poster() { # @test
    run bash party_invitations.sh poster

    assert_success
    local expected=(
        '*****************************'
        '*     YOU ARE INVITED!      *'
        '*                           *'
        '*    Cake, games and fun    *'
        '*****************************'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:2
test_invite_fills_in_the_details() { # @test
    run bash party_invitations.sh invite Maya Sam '3 pm'

    assert_success
    local expected=(
        'Dear Maya,'
        ''
        "Please come to Sam's party."
        'It starts at 3 pm.'
        ''
        'See you there!'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:2
test_invite_with_other_details() { # @test
    run bash party_invitations.sh invite 'Mary  Jane' "O'Brien" 'half past *'

    assert_success
    local expected=(
        'Dear Mary  Jane,'
        ''
        "Please come to O'Brien's party."
        'It starts at half past *.'
        ''
        'See you there!'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:3
test_template_is_printed_literally() { # @test
    run bash party_invitations.sh template

    assert_success
    local expected=(
        'Name: $guest'
        'Number of people: $((adults + children))'
        'Reply sent: $(date)'
        'I can spend up to $20 on a present.'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:4
test_directions_are_written_to_the_file() { # @test
    run bash party_invitations.sh directions "$directions_file" Maya '12 Elm Street'

    assert_success
    assert_output ''
    run cat "$directions_file"
    local expected=(
        'Directions for Maya'
        ''
        'Go to 12 Elm Street.'
        'Look for the balloons on the gate.'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:4
test_directions_replace_the_old_contents() { # @test
    echo 'old directions' > "$directions_file"

    run bash party_invitations.sh directions "$directions_file" 'Mary  Jane' '7 Oak Lane *'

    assert_success
    assert_output ''
    run cat "$directions_file"
    local expected=(
        'Directions for Mary  Jane'
        ''
        'Go to 7 Oak Lane *.'
        'Look for the balloons on the gate.'
    )
    assert_output "$(printf '%s\n' "${expected[@]}")"
}

# bats test_tags=task:5
test_cheer_prints_the_reply_in_uppercase() { # @test
    run bash party_invitations.sh cheer 'Yes, I will be there!'

    assert_success
    assert_output 'YES, I WILL BE THERE!'
}

# bats test_tags=task:5
test_cheer_keeps_spacing_and_symbols() { # @test
    run bash party_invitations.sh cheer 'count me  in *'

    assert_success
    assert_output 'COUNT ME  IN *'
}
