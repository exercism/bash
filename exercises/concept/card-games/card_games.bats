#!/usr/bin/env bats
load bats-extra

# Task 1: format_hand

# bats test_tags=task:1
@test "format_hand with comma separator" {
    run bash card_games.sh format_hand "," 2 5 7 9
    assert_success
    assert_output "2,5,7,9"
}

# bats test_tags=task:1
@test "format_hand with colon separator" {
    run bash card_games.sh format_hand ":" "Ace" "King" "Queen"
    assert_success
    assert_output "Ace:King:Queen"
}

# bats test_tags=task:1
@test "format_hand preserves spaces inside card names" {
    run bash card_games.sh format_hand "|" "Ace of Spades" "10 of Hearts" "Queen of Clubs"
    assert_success
    assert_output "Ace of Spades|10 of Hearts|Queen of Clubs"
}

# bats test_tags=task:1
@test "format_hand with single card" {
    run bash card_games.sh format_hand "," 7
    assert_success
    assert_output "7"
}

# bats test_tags=task:1
@test "format_hand preserves glob characters" {
    run bash card_games.sh format_hand "," "*" "?" "[a-z]"
    assert_success
    assert_output "*,?,[a-z]"
}

# bats test_tags=task:1
@test "format_hand with empty hand" {
    run bash card_games.sh format_hand ","
    assert_success
    assert_output ""
}

# Task 2: deal_cards

# bats test_tags=task:2
@test "deal_cards from the middle of the deck" {
    run bash card_games.sh deal_cards 1 3 2 4 6 8 10
    assert_success
    assert_output "4 6 8"
}

# bats test_tags=task:2
@test "deal_cards from the start of the deck" {
    run bash card_games.sh deal_cards 0 2 2 4 6 8 10
    assert_success
    assert_output "2 4"
}

# bats test_tags=task:2
@test "deal_cards with count exceeding remaining cards" {
    run bash card_games.sh deal_cards 3 5 2 4 6 8 10
    assert_success
    assert_output "8 10"
}

# bats test_tags=task:2
@test "deal_cards preserves spaces and glob characters" {
    run bash card_games.sh deal_cards 1 2 "Ace of Spades" "*" "Queen of Clubs"
    assert_success
    assert_output "* Queen of Clubs"
}

# bats test_tags=task:2
@test "deal_cards with zero count" {
    run bash card_games.sh deal_cards 1 0 2 4 6 8 10
    assert_success
    assert_output ""
}

# Task 3: rest_of_deck

# bats test_tags=task:3
@test "rest_of_deck from an offset" {
    run bash card_games.sh rest_of_deck 2 2 4 6 8 10
    assert_success
    assert_output "6 8 10"
}

# bats test_tags=task:3
@test "rest_of_deck from offset 0" {
    run bash card_games.sh rest_of_deck 0 2 4 6
    assert_success
    assert_output "2 4 6"
}

# bats test_tags=task:3
@test "rest_of_deck beyond end of deck" {
    run bash card_games.sh rest_of_deck 10 2 4 6
    assert_success
    assert_output ""
}

# Task 4: preview_bonus

# bats test_tags=task:4
@test "preview_bonus appends bonus without mutating original hand" {
    run bash card_games.sh preview_bonus 11 2 4 6
    assert_success
    assert_line --index 0 "2 4 6 11"
    assert_line --index 1 "2 4 6"
}

# bats test_tags=task:4
@test "preview_bonus preserves cards with spaces" {
    run bash card_games.sh preview_bonus "Joker" "Ace of Spades" "2 of Hearts"
    assert_success
    assert_line --index 0 "Ace of Spades 2 of Hearts Joker"
    assert_line --index 1 "Ace of Spades 2 of Hearts"
}

# bats test_tags=task:4
@test "preview_bonus on empty hand" {
    run bash card_games.sh preview_bonus 11
    assert_success
    assert_line --index 0 "11"
    assert_line --index 1 ""
}

# Task 5: draw_card

# bats test_tags=task:5
@test "draw_card mutates the hand in place" {
    run bash card_games.sh draw_card 11 2 4 6
    assert_success
    assert_output "2 4 6 11"
}

# bats test_tags=task:5
@test "draw_card preserves cards with spaces" {
    run bash card_games.sh draw_card "King of Diamonds" "Ace of Spades" "2 of Hearts"
    assert_success
    assert_output "Ace of Spades 2 of Hearts King of Diamonds"
}

# bats test_tags=task:5
@test "draw_card into empty hand" {
    run bash card_games.sh draw_card 11
    assert_success
    assert_output "11"
}
