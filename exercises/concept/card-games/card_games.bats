#!/usr/bin/env bats
load bats-extra

# `run --keep-empty-lines` keeps a trailing empty line in $output,
# and this flag requires at least bats 1.5.
bats_require_minimum_version 1.5.0

# Task 1: format_hand

# bats test_tags=task:1
test_format_hand_with_comma_separator() { # @test
    run bash card_games.sh format_hand "," 2 5 7 9
    assert_success
    assert_output "2,5,7,9"
}

# bats test_tags=task:1
test_format_hand_with_colon_separator() { # @test
    run bash card_games.sh format_hand ":" "Ace" "King" "Queen"
    assert_success
    assert_output "Ace:King:Queen"
}

# bats test_tags=task:1
test_format_hand_uses_only_first_character_of_separator() { # @test
    run bash card_games.sh format_hand ", " 2 5 7 9
    assert_success
    assert_output "2,5,7,9"
}

# bats test_tags=task:1
test_format_hand_preserves_spaces_inside_card_names() { # @test
    run bash card_games.sh format_hand "|" "Ace of Spades" "10 of Hearts" "Queen of Clubs"
    assert_success
    assert_output "Ace of Spades|10 of Hearts|Queen of Clubs"
}

# bats test_tags=task:1
test_format_hand_with_single_card() { # @test
    run bash card_games.sh format_hand "," 7
    assert_success
    assert_output "7"
}

# bats test_tags=task:1
test_format_hand_preserves_glob_characters() { # @test
    run bash card_games.sh format_hand "," "*" "?" "[a-z]"
    assert_success
    assert_output "*,?,[a-z]"
}

# bats test_tags=task:1
test_format_hand_with_empty_hand() { # @test
    run --keep-empty-lines bash card_games.sh format_hand ","
    assert_success
    assert_output $'\n'
}

# Task 2: deal_cards

# bats test_tags=task:2
test_deal_cards_from_the_middle_of_the_deck() { # @test
    run bash card_games.sh deal_cards 1 3 2 4 6 8 10
    assert_success
    assert_output "4 6 8"
}

# bats test_tags=task:2
test_deal_cards_from_the_start_of_the_deck() { # @test
    run bash card_games.sh deal_cards 0 2 2 4 6 8 10
    assert_success
    assert_output "2 4"
}

# bats test_tags=task:2
test_deal_cards_with_count_exceeding_remaining_cards() { # @test
    run bash card_games.sh deal_cards 3 5 2 4 6 8 10
    assert_success
    assert_output "8 10"
}

# bats test_tags=task:2
test_deal_cards_preserves_spaces_and_glob_characters() { # @test
    run bash card_games.sh deal_cards 1 2 "Ace of Spades" "*" "Queen of Clubs"
    assert_success
    assert_output "* Queen of Clubs"
}

# bats test_tags=task:2
test_deal_cards_with_zero_count() { # @test
    run --keep-empty-lines bash card_games.sh deal_cards 1 0 2 4 6 8 10
    assert_success
    assert_output $'\n'
}

# Task 3: rest_of_deck

# bats test_tags=task:3
test_rest_of_deck_from_an_offset() { # @test
    run bash card_games.sh rest_of_deck 2 2 4 6 8 10
    assert_success
    assert_output "6 8 10"
}

# bats test_tags=task:3
test_rest_of_deck_from_offset_0() { # @test
    run bash card_games.sh rest_of_deck 0 2 4 6
    assert_success
    assert_output "2 4 6"
}

# bats test_tags=task:3
test_rest_of_deck_beyond_end_of_deck() { # @test
    run --keep-empty-lines bash card_games.sh rest_of_deck 10 2 4 6
    assert_success
    assert_output $'\n'
}

# bats test_tags=task:3
test_rest_of_deck_preserves_spaces_and_glob_characters() { # @test
    run bash card_games.sh rest_of_deck 1 "2 of Hearts" "*" "Ace of  Spades"
    assert_success
    assert_output "* Ace of  Spades"
}

# Task 4: preview_bonus

# bats test_tags=task:4
test_preview_bonus_appends_bonus_without_mutating_original_hand() { # @test
    run bash card_games.sh preview_bonus 11 2 4 6
    assert_success
    assert_line --index 0 "2 4 6 11"
    assert_line --index 1 "2 4 6"
}

# bats test_tags=task:4
test_preview_bonus_preserves_cards_with_spaces() { # @test
    run bash card_games.sh preview_bonus "Joker" "Ace of  Spades" "*"
    assert_success
    assert_line --index 0 "Ace of  Spades * Joker"
    assert_line --index 1 "Ace of  Spades *"
}

# bats test_tags=task:4
test_preview_bonus_on_empty_hand() { # @test
    run --keep-empty-lines bash card_games.sh preview_bonus 11
    assert_success
    assert_output $'11\n\n'
}

# bats test_tags=task:4
test_preview_with_bonus_function_prints_the_previewed_hand() { # @test
    run bash -c 'source card_games.sh; preview_with_bonus "b" "a"'
    assert_success
    assert_output "a b"
}

# Task 5: draw_card

# bats test_tags=task:5
test_draw_card_mutates_the_hand_in_place() { # @test
    run bash card_games.sh draw_card 11 2 4 6
    assert_success
    assert_output "2 4 6 11"
}

# bats test_tags=task:5
test_draw_card_preserves_cards_with_spaces() { # @test
    run bash card_games.sh draw_card "King of  Diamonds" "Ace of Spades" "*"
    assert_success
    assert_output "Ace of Spades * King of  Diamonds"
}

# bats test_tags=task:5
test_draw_card_into_empty_hand() { # @test
    run bash card_games.sh draw_card 11
    assert_success
    assert_output "11"
}

# bats test_tags=task:5
test_draw_in_place_function_appends_to_the_named_array() { # @test
    run bash -c 'source card_games.sh; test_cards=("a"); draw_in_place test_cards "b"; echo "${test_cards[*]}"'
    assert_success
    assert_output "a b"
}

# Task 6: split_hand

# bats test_tags=task:6
test_split_hand_with_comma_separator() { # @test
    local sep=","
    local input="2,5,7,9"
    local expected
    expected=$(cat <<'END_EXPECTED'
2
5
7
9
END_EXPECTED
    )
    run bash card_games.sh split_hand "$sep" "$input"
    assert_success
    assert_output "$expected"
}

# bats test_tags=task:6
test_split_hand_with_another_separator() { # @test
    local sep=":"
    local input="Ace:King:Queen"
    local expected
    expected=$(cat <<'END_EXPECTED'
Ace
King
Queen
END_EXPECTED
    )
    run bash card_games.sh split_hand "$sep" "$input"
    assert_success
    assert_output "$expected"
}

# bats test_tags=task:6
test_split_hand_preserves_spaces_inside_card_names() { # @test
    local sep="|"
    local input="Ace of Spades|10 of Hearts"
    local expected
    expected=$(cat <<'END_EXPECTED'
Ace of Spades
10 of Hearts
END_EXPECTED
    )
    run bash card_games.sh split_hand "$sep" "$input"
    assert_success
    assert_output "$expected"
}

# bats test_tags=task:6
test_split_hand_preserves_glob_characters() { # @test
    local sep=","
    local input="*,?,[a-z]"
    local expected
    expected=$(cat <<'END_EXPECTED'
*
?
[a-z]
END_EXPECTED
    )
    run bash card_games.sh split_hand "$sep" "$input"
    assert_success
    assert_output "$expected"
}

# bats test_tags=task:6
test_split_hand_preserves_backslashes() { # @test
    local sep=","
    local input='Ace\King,Queen'
    local expected
    expected=$(cat <<'END_EXPECTED'
Ace\King
Queen
END_EXPECTED
    )
    run bash card_games.sh split_hand "$sep" "$input"
    assert_success
    assert_output "$expected"
}

# bats test_tags=task:6
test_split_hand_with_empty_string() { # @test
    run --keep-empty-lines bash card_games.sh split_hand "," ""
    assert_success
    assert_output $'\n'
}
