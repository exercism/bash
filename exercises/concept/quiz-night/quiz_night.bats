#!/usr/bin/env bats
# The single-quoted scripts are expanded by the new shell.
# shellcheck disable=SC2016

load bats-extra

setup() {
    unset name score team winner rounds
}

# Run some commands in a new shell that has loaded the script.
quiz() {
    run bash -c "source ./quiz_night.sh; $1"
}

# Run a command, check what it prints, and check that it changes
# no other variables or settings.
# The third argument names a variable that the command may create.
assert_changes_nothing_else() {
    quiz '
        names() { compgen -v | grep -vxF -e BASH_REMATCH -e "'"${3-}"'"; }
        before="" after="" ifs=$IFS flags=$-
        before=$(names)
        {
            '"$1"'
        }
        after=$(names)
        [[ $before == "$after" ]] || echo "variables were created or removed"
        [[ $IFS == "$ifs" && $- == "$flags" ]] || echo "shell settings were changed"
    '
    assert_success
    assert_output "$2"
}

# Task 1: Total the points

# bats test_tags=task:1
test_total_points_adds_the_scores() { # @test
    quiz 'total_points 3 5 2'
    assert_success
    assert_output "10"
}

# bats test_tags=task:1
test_total_points_of_nothing_is_zero() { # @test
    quiz 'total_points'
    assert_success
    assert_output "0"
}

# bats test_tags=task:1
test_total_points_adds_zero_and_negative_scores() { # @test
    quiz 'total_points 5 -3 0'
    assert_success
    assert_output "2"
}

# bats test_tags=task:1
test_total_points_leaves_the_callers_variables_alone() { # @test
    quiz '
        total=99 sum=98 points=97 i=96 n=95 score=94
        total_points 3 5 2
        echo "$total $sum $points $i $n $score"
    '
    assert_success
    assert_output $'10\n99 98 97 96 95 94'
}

# bats test_tags=task:1
test_total_points_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else 'total_points 3 5' "8"
}

# Task 2: Read a score card

# bats test_tags=task:2
test_split_card_assigns_the_callers_variables() { # @test
    quiz '
        show() {
            local name score
            split_card "Ada Lovelace:42"
            echo "$name has $score"
        }
        show
        echo "${name-unset} ${score-unset}"
    '
    assert_success
    assert_output $'Ada Lovelace has 42\nunset unset'
}

# bats test_tags=task:2
test_split_card_keeps_spaces_and_glob_characters_in_a_name() { # @test
    quiz '
        show() {
            local name score
            split_card "  Alan   *  Turing:7"
            echo "[$name] [$score]"
        }
        show
    '
    assert_success
    assert_output "[  Alan   *  Turing] [7]"
}

# bats test_tags=task:2
test_split_card_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else '
        play() {
            local name score
            split_card "Ada:1"
            echo "$name $score"
        }
        play
    ' "Ada 1"
}

# Task 3: Cheer for a team

# bats test_tags=task:3
test_cheer_uses_the_global_team() { # @test
    quiz 'team="Night  Owls"; cheer'
    assert_success
    assert_output 'Go, Night  Owls!'
}

# bats test_tags=task:3
test_cheer_uses_the_callers_local_team() { # @test
    quiz '
        team=Owls
        match() {
            local team=Foxes
            cheer
        }
        match
    '
    assert_success
    assert_output 'Go, Foxes!'
}

# bats test_tags=task:3
test_cheer_for_cheers_for_the_given_team_without_changing_the_global_one() { # @test
    quiz 'team=Owls; cheer_for "Red  Hawks"; cheer'
    assert_success
    assert_output $'Go, Red  Hawks!\nGo, Owls!'
}

# bats test_tags=task:3
test_cheer_for_uses_cheer() { # @test
    quiz 'cheer() { echo "cheering $team"; }; cheer_for Hawks'
    assert_success
    assert_output "cheering Hawks"
}

# bats test_tags=task:3
test_cheer_for_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else 'cheer_for Hawks' 'Go, Hawks!'
}

# Task 4: Crown the winner

# bats test_tags=task:4
test_crown_assigns_the_global_winner() { # @test
    quiz 'crown "Grace  Hopper"; echo "$winner"'
    assert_success
    assert_output "Grace  Hopper"
}

# bats test_tags=task:4
test_crown_assigns_the_global_winner_past_a_callers_local_one() { # @test
    quiz '
        final() {
            local winner=nobody
            crown Grace
            echo "inside: $winner"
        }
        final
        echo "outside: $winner"
    '
    assert_success
    assert_output $'inside: nobody\noutside: Grace'
}

# bats test_tags=task:4
test_crown_can_crown_a_new_winner() { # @test
    quiz 'crown Ada; crown Grace; echo "$winner"'
    assert_success
    assert_output "Grace"
}

# bats test_tags=task:4
test_crown_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else 'crown Grace; echo "$winner"' "Grace" winner
}

# Task 5: Fix the number of rounds

# bats test_tags=task:5
test_set_rounds_assigns_the_global_rounds() { # @test
    quiz 'set_rounds 12; echo "$rounds"'
    assert_success
    assert_output "12"
}

# bats test_tags=task:5
test_set_rounds_makes_rounds_read_only() { # @test
    quiz 'set_rounds 5; (rounds=10) 2>/dev/null || echo "cannot change"; echo "$rounds"'
    assert_success
    assert_output $'cannot change\n5'
}

# bats test_tags=task:5
test_set_rounds_assigns_the_global_rounds_past_a_callers_local_one() { # @test
    quiz '
        final() {
            local rounds=1
            set_rounds 5
            echo "inside: $rounds"
        }
        final
        echo "outside: $rounds"
    '
    assert_success
    assert_output $'inside: 1\noutside: 5'
}

# bats test_tags=task:5
test_set_rounds_makes_the_global_rounds_read_only_past_a_callers_local_one() { # @test
    quiz '
        final() {
            local rounds=1
            set_rounds 5
            rounds=2
            echo "inside: $rounds"
        }
        final
        (rounds=10) 2>/dev/null || echo "cannot change"
        echo "outside: $rounds"
    '
    assert_success
    assert_output $'inside: 2\ncannot change\noutside: 5'
}

# bats test_tags=task:5
test_set_rounds_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else 'set_rounds 3; echo "$rounds"' "3" rounds
}

# Task 6: Have a practice round

# bats test_tags=task:6
test_practice_runs_the_command_with_its_arguments() { # @test
    quiz 'practice printf "[%s]" "one  two" "*"'
    assert_success
    assert_output "[one  two][*]"
}

# bats test_tags=task:6
test_practice_forgets_changes_to_variables() { # @test
    quiz '
        team=Owls
        rename() {
            team=Hawks
            winner=Hawks
            echo "$team"
        }
        practice rename
        echo "$team ${winner-unset}"
    '
    assert_success
    assert_output $'Hawks\nOwls unset'
}

# bats test_tags=task:6
test_practice_forgets_changes_to_any_variable() { # @test
    quiz '
        rename() {
            mascot=Owl
            echo "$mascot"
        }
        practice rename
        echo "${mascot-unset}"
    '
    assert_success
    assert_output $'Owl\nunset'
}

# bats test_tags=task:6
test_practice_changes_no_other_variables_or_settings() { # @test
    assert_changes_nothing_else 'practice echo hello' "hello"
}
