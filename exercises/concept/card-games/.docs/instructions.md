# Instructions

Elyse is ready to play some card games with her friends.
She needs a few helper operations to format hands, deal slices from a deck, preview bonus cards, draw cards into her hand, and split a string into a hand of cards.

You have six tasks, one for each operation.
Do not print anything other than the requested output.

This program uses a _subcommand interface_.
The first argument names the operation to perform, and the remaining arguments are that operation's own inputs.
The starter code in `card_games.sh` already handles the `case` dispatch and argument extraction for you.

## 1. Format a hand as a separated string

Given a separator string and a list of cards, print all the cards on a single line joined by the first character of the separator.
If the hand is empty, print an empty line.

```bash
bash card_games.sh format_hand "," 2 5 7 9
```

```text
2,5,7,9
```

## 2. Deal a slice of cards from a deck

Given a starting `offset` (counting from 0), a `count`, and a list of cards in the deck, print `count` cards starting at `offset`, separated by spaces on a single line.
If fewer than `count` cards remain, print all that remain.
If `count` is `0`, print an empty line.

```bash
bash card_games.sh deal_cards 1 3 2 4 6 8 10
```

```text
4 6 8
```

## 3. Take the rest of the deck

Given a starting `offset` (counting from 0) and a list of cards in the deck, print all cards from `offset` to the end of the deck, separated by spaces on a single line.
If `offset` is past the end of the deck, print an empty line.

```bash
bash card_games.sh rest_of_deck 2 2 4 6 8 10
```

```text
6 8 10
```

## 4. Preview a bonus card without modifying the hand

Given a `bonus` card and a list of cards in `hand`, complete the `preview_with_bonus` function so it receives the bonus card and the elements of `hand` by value, appends the bonus card to its local copy, and prints the previewed hand on a single line, separated by spaces.
Then, back in the `preview_bonus` branch, print the original `hand` the same way on a second line to confirm it was not modified (if `hand` was empty, the second line is empty).

```bash
bash card_games.sh preview_bonus 11 2 4 6
```

```text
2 4 6 11
2 4 6
```

## 5. Draw a card into the hand in place

Given a `new_card` and a list of cards in `hand`, complete the `draw_in_place` function.
`draw_in_place` receives the **name** of the `hand` array and `new_card`.
It appends `new_card` to the caller's array using a nameref.
Then let the `draw_card` branch print the updated `hand` on a single line, separated by spaces.

```bash
bash card_games.sh draw_card 11 2 4 6
```

```text
2 4 6 11
```

## 6. Split a string into a hand of cards

Elyse's friend sends a hand of cards as a single string.
Given a separator character and that string, split the string into a `hand` array, then print each card on its own line.
If the string is empty, print an empty line.

```bash
bash card_games.sh split_hand "," "Ace of Spades,7,Queen of Clubs"
```

```text
Ace of Spades
7
Queen of Clubs
```
