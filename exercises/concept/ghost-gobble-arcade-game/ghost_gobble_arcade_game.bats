#!/usr/bin/env bats
load bats-extra

# Task 1. Eat a ghost

# bats test_tags=task:1
test_eat_ghost_with_an_active_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh eat_ghost true true

    assert_success
    assert_output ''
}

# bats test_tags=task:1
test_cannot_eat_ghost_without_a_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh eat_ghost false true

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:1
test_cannot_eat_ghost_without_touching_it() { # @test
    run bash ghost_gobble_arcade_game.sh eat_ghost true false

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:1
test_nothing_to_eat() { # @test
    run bash ghost_gobble_arcade_game.sh eat_ghost false false

    assert_failure 1
    assert_output ''
}

# Task 2. Score points

# bats test_tags=task:2
test_scored_by_eating_a_dot() { # @test
    run bash ghost_gobble_arcade_game.sh scored false true

    assert_success
    assert_output ''
}

# bats test_tags=task:2
test_scored_by_eating_a_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh scored true false

    assert_success
    assert_output ''
}

# bats test_tags=task:2
test_scored_by_eating_both() { # @test
    run bash ghost_gobble_arcade_game.sh scored true true

    assert_success
    assert_output ''
}

# bats test_tags=task:2
test_did_not_score() { # @test
    run bash ghost_gobble_arcade_game.sh scored false false

    assert_failure 1
    assert_output ''
}

# Task 3. Lose the game

# bats test_tags=task:3
test_lost_by_touching_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh lost false true

    assert_success
    assert_output ''
}

# bats test_tags=task:3
test_not_lost_with_an_active_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh lost true true

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:3
test_not_lost_when_not_touching_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh lost false false

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:3
test_not_lost_with_a_power_pellet_and_no_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh lost true false

    assert_failure 1
    assert_output ''
}

# Task 4. Win the game

# bats test_tags=task:4
test_won_after_eating_all_the_dots() { # @test
    run bash ghost_gobble_arcade_game.sh won true false false

    assert_success
    assert_output ''
}

# bats test_tags=task:4
test_won_while_eating_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh won true true true

    assert_success
    assert_output ''
}

# bats test_tags=task:4
test_won_with_a_power_pellet_and_no_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh won true true false

    assert_success
    assert_output ''
}

# bats test_tags=task:4
test_not_won_when_caught_by_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh won true false true

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:4
test_not_won_with_dots_left() { # @test
    run bash ghost_gobble_arcade_game.sh won false false false

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:4
test_not_won_with_dots_left_while_eating_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh won false true true

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:4
test_not_won_with_dots_left_and_a_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh won false true false

    assert_failure 1
    assert_output ''
}

# bats test_tags=task:4
test_not_won_with_dots_left_when_caught_by_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh won false false true

    assert_failure 1
    assert_output ''
}

# Task 5. Count the points

# bats test_tags=task:5
test_points_for_no_events() { # @test
    run bash ghost_gobble_arcade_game.sh points

    assert_success
    assert_output '0'
}

# bats test_tags=task:5
test_points_for_a_dot() { # @test
    run bash ghost_gobble_arcade_game.sh points dot

    assert_success
    assert_output '10'
}

# bats test_tags=task:5
test_points_for_a_power_pellet() { # @test
    run bash ghost_gobble_arcade_game.sh points pellet

    assert_success
    assert_output '50'
}

# bats test_tags=task:5
test_points_for_a_ghost() { # @test
    run bash ghost_gobble_arcade_game.sh points ghost

    assert_success
    assert_output '200'
}

# bats test_tags=task:5
test_points_for_many_events() { # @test
    run bash ghost_gobble_arcade_game.sh points dot dot pellet ghost ghost

    assert_success
    assert_output '470'
}

# Task 6. Show the scoreboard

# bats test_tags=task:6
test_scoreboard_with_no_events() { # @test
    run bash ghost_gobble_arcade_game.sh scoreboard

    assert_success
    assert_output 'Score: 0'
}

# bats test_tags=task:6
test_scoreboard_with_many_events() { # @test
    run bash ghost_gobble_arcade_game.sh scoreboard dot pellet ghost

    assert_success
    assert_output 'Score: 260'
}
