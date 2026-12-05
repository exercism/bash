# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier she only uses the cards 1 to 10, so her stack of cards can be represented by a list of numbers.
The position of a card corresponds to the index in the array: position 0 is the bottom card, position 1 is the card above it, and the highest position is the top card.

You have eight tasks, one for each operation that Elyse wants to perform.
Do not print anything other than the requested output.

This program uses a _subcommand interface_.
The first argument names the operation to perform, and the remaining arguments are that operation's own inputs.

The starter code selects the operation with a `case` command, which you read about in the [Conditionals][conditionals] concept.
That structure is already written for you: you only have to fill in the branches.

The cards of the stack are always the last arguments, ordered from the bottom card to the top card.
When a task asks you to print the stack, print all of its cards on a single line, separated by one space, with the bottom card first.

## 1. Retrieve a card from a stack

Print the card at the given position.
If there is no card at that position, print an empty line.

In the example below, the given position is the `2` that follows `get_card`, and the stack of cards is `3 2 6 4 8`.
The `2` inside the stack is just one of Elyse's cards, not a position.

```bash
bash elyses_enchantments.sh get_card 2 3 2 6 4 8
```

```text
6
```

## 2. Exchange a card in the stack

Perform some sleight of hand and exchange the card at the given position with the given card.
Print the adjusted stack.

In the example below, the given position is `2`, the card to exchange with is `9`, and the stack of cards is `3 2 6 4 8`.

```bash
bash elyses_enchantments.sh set_card 2 9 3 2 6 4 8
```

```text
3 2 9 4 8
```

## 3. Insert a card at the top of the stack

Make a card appear by inserting the given card at the top of the stack.
The top of the stack is the _end_ of the array.
Print the adjusted stack.

In the example below, the card to insert is `9`, and the stack of cards is `3 2 6 4 8`.

```bash
bash elyses_enchantments.sh insert_at_top 9 3 2 6 4 8
```

```text
3 2 6 4 8 9
```

## 4. Remove a card from the stack

Make a card disappear by removing the card at the given position.
Print the adjusted stack.

Removing an element does not renumber the remaining elements, so the array keeps a gap.
That does not matter here: when you print the _values_ of the array, the gap is skipped.

In the example below, the given position is `2`, and the stack of cards is `3 2 6 4 8`.

```bash
bash elyses_enchantments.sh remove_card 2 3 2 6 4 8
```

```text
3 2 4 8
```

## 5. Remove the top card from the stack

Make a card disappear by removing the top card, whatever the size of the stack happens to be.
Print the adjusted stack.

~~~~exercism/note
An empty stack has no top card, and bash reports an error if you ask it to remove the element at index `-1`.
Remove the top card only when the stack actually has cards in it.
~~~~

In the example below, the stack of cards is `3 2 6 4 8`; this operation takes no other argument.

```bash
bash elyses_enchantments.sh remove_at_top 3 2 6 4 8
```

```text
3 2 6 4
```

## 6. Insert a card at the bottom of the stack

Make a card appear by inserting the given card at the bottom of the stack.
The bottom of the stack is the _start_ of the array, so every card that is already there moves to a higher position: index 0 now holds the new card `9`, index 1 holds `3`, and so on.
Print the adjusted stack.

In the example below, the card to insert is `9`, and the stack of cards is `3 2 6 4 8`.

```bash
bash elyses_enchantments.sh insert_at_bottom 9 3 2 6 4 8
```

```text
9 3 2 6 4 8
```

## 7. Remove a card from the bottom of the stack

Make a card disappear by removing the bottom card.
Every remaining card moves to a lower position: index 0 now holds `2`, index 1 holds `6`, and so on.
Unlike removing a card from the middle of the stack, this leaves no gap behind.
Print the adjusted stack.

In the example below, the stack of cards is `3 2 6 4 8`; this operation takes no other argument.

```bash
bash elyses_enchantments.sh remove_at_bottom 3 2 6 4 8
```

```text
2 6 4 8
```

## 8. Check the size of the stack

Check whether the size of the stack is equal to the given size.
Print `true` if it is, and `false` if it is not.

In the example below, the given size is `5`, and the stack of cards is `3 2 6 4 8`.

```bash
bash elyses_enchantments.sh check_size 5 3 2 6 4 8
```

```text
true
```

[conditionals]: https://exercism.org/tracks/bash/concepts/conditionals
