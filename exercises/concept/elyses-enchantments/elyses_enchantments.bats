#!/usr/bin/env bats
load bats-extra

# Each test runs one subcommand of the script.
# The cards are given from the bottom of the stack to the top.

# bats test_tags=task:1
test_card_at_the_given_position() { # @test
    run bash elyses_enchantments.sh get_card 2 3 2 6 4 8

    assert_success
    assert_output '6'
}

# bats test_tags=task:1
test_card_at_the_bottom_position() { # @test
    run bash elyses_enchantments.sh get_card 0 3 2 6 4 8

    assert_success
    assert_output '3'
}

# bats test_tags=task:1
test_card_at_the_top_position() { # @test
    run bash elyses_enchantments.sh get_card 4 3 2 6 4 8

    assert_success
    assert_output '8'
}

# bats test_tags=task:1
test_position_beyond_the_top_of_the_stack() { # @test
    # add a "positive test" so the "negative test" does not
    # inadvertently pass with an unimplemented solution.

    run bash elyses_enchantments.sh get_card 4 3 2 6 4 8

    assert_success
    assert_output '8'

    run bash elyses_enchantments.sh get_card 7 3 2 6 4 8

    assert_success
    refute_output
}

# bats test_tags=task:2
test_exchanging_the_card_at_the_given_position() { # @test
    run bash elyses_enchantments.sh set_card 2 9 3 2 6 4 8

    assert_success
    assert_output '3 2 9 4 8'
}

# bats test_tags=task:2
test_exchanging_the_bottom_card() { # @test
    run bash elyses_enchantments.sh set_card 0 9 3 2 6 4 8

    assert_success
    assert_output '9 2 6 4 8'
}

# bats test_tags=task:2
test_exchanging_the_top_card() { # @test
    run bash elyses_enchantments.sh set_card 4 9 3 2 6 4 8

    assert_success
    assert_output '3 2 6 4 9'
}

# bats test_tags=task:3
test_inserting_a_card_at_the_top() { # @test
    run bash elyses_enchantments.sh insert_at_top 9 3 2 6 4 8

    assert_success
    assert_output '3 2 6 4 8 9'
}

# bats test_tags=task:3
test_inserting_a_card_at_the_top_of_a_single_card_stack() { # @test
    run bash elyses_enchantments.sh insert_at_top 9 5

    assert_success
    assert_output '5 9'
}

# bats test_tags=task:4
test_removing_the_card_at_the_given_position() { # @test
    run bash elyses_enchantments.sh remove_card 2 3 2 6 4 8

    assert_success
    assert_output '3 2 4 8'
}

# bats test_tags=task:4
test_removing_the_bottom_card_by_position() { # @test
    run bash elyses_enchantments.sh remove_card 0 3 2 6 4 8

    assert_success
    assert_output '2 6 4 8'
}

# bats test_tags=task:5
test_removing_the_top_card() { # @test
    run bash elyses_enchantments.sh remove_at_top 3 2 6 4 8

    assert_success
    assert_output '3 2 6 4'
}

# bats test_tags=task:5
test_removing_the_top_card_of_a_two_card_stack() { # @test
    run bash elyses_enchantments.sh remove_at_top 5 7

    assert_success
    assert_output '5'
}

# bats test_tags=task:5
test_removing_the_top_card_of_an_empty_stack() { # @test
    # again, a positive test before a negative test

    run bash elyses_enchantments.sh remove_at_top 5 7

    assert_success
    assert_output '5'

    run bash elyses_enchantments.sh remove_at_top

    assert_success
    refute_output
}

# bats test_tags=task:6
test_inserting_a_card_at_the_bottom() { # @test
    run bash elyses_enchantments.sh insert_at_bottom 9 3 2 6 4 8

    assert_success
    assert_output '9 3 2 6 4 8'
}

# bats test_tags=task:6
test_inserting_a_card_at_the_bottom_of_an_empty_stack() { # @test
    run bash elyses_enchantments.sh insert_at_bottom 9

    assert_success
    assert_output '9'
}

# bats test_tags=task:7
test_removing_the_bottom_card() { # @test
    run bash elyses_enchantments.sh remove_at_bottom 3 2 6 4 8

    assert_success
    assert_output '2 6 4 8'
}

# bats test_tags=task:7
test_removing_the_bottom_card_of_a_two_card_stack() { # @test
    run bash elyses_enchantments.sh remove_at_bottom 5 7

    assert_success
    assert_output '7'
}

# bats test_tags=task:8
test_stack_size_matches() { # @test
    run bash elyses_enchantments.sh check_size 5 3 2 6 4 8

    assert_success
    assert_output 'true'
}

# bats test_tags=task:8
test_stack_size_does_not_match() { # @test
    run bash elyses_enchantments.sh check_size 4 3 2 6 4 8

    assert_success
    assert_output 'false'
}

# bats test_tags=task:8
test_an_empty_stack_has_size_zero() { # @test
    run bash elyses_enchantments.sh check_size 0

    assert_success
    assert_output 'true'
}
