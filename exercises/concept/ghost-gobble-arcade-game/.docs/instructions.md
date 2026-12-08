# Instructions

You are writing the rules for an arcade game in which Pac-Man gobbles dots while being chased by ghosts.

Write one function for each task, all in the same script.
The script you are given runs the function named by its first argument, and passes it the remaining arguments.

In tasks 1 to 4, each function answers a yes-or-no question.
Its arguments are each either `true` or `false`.
The function answers with its _exit status_: 0 means yes, and 1 means no.
It must not print anything.

## 1. Eat a ghost

Write the function `eat_ghost`.
Its arguments are whether a power pellet is active, and whether Pac-Man is touching a ghost.
Pac-Man can eat a ghost if a power pellet is active and Pac-Man is touching a ghost.

```text
$ bash ghost_gobble_arcade_game.sh eat_ghost false true
$ echo $?
1
```

## 2. Score points

Write the function `scored`.
Its arguments are whether Pac-Man is touching a power pellet, and whether Pac-Man is touching a dot.
Pac-Man scores if touching a power pellet or a dot.

```text
$ bash ghost_gobble_arcade_game.sh scored true false
$ echo $?
0
```

## 3. Lose the game

Write the function `lost`.
Its arguments are the same as for `eat_ghost`.
Pac-Man loses if touching a ghost that cannot be eaten.
Use your `eat_ghost` function.

```text
$ bash ghost_gobble_arcade_game.sh lost false true
$ echo $?
0
```

## 4. Win the game

Write the function `won`.
Its arguments are whether all the dots have been eaten, whether a power pellet is active, and whether Pac-Man is touching a ghost.
Pac-Man wins if all the dots have been eaten and the game is not lost.
Use your `lost` function.

```text
$ bash ghost_gobble_arcade_game.sh won true false true
$ echo $?
1
```

## 5. Count the points

Write the function `points`.
Each argument is something that Pac-Man ate, and there may be any number of them, including none.

| Argument | Points |
| -------- | ------ |
| `dot`    | 10     |
| `pellet` | 50     |
| `ghost`  | 200    |

Print the total number of points.
Declare the variables of your function as local.

```text
$ bash ghost_gobble_arcade_game.sh points dot dot ghost
220
```

## 6. Show the scoreboard

Write the function `scoreboard`.
Its arguments are the same as for `points`.
Print `Score: ` followed by the total number of points.
Capture the output of your `points` function to get the total.

```text
$ bash ghost_gobble_arcade_game.sh scoreboard dot pellet
Score: 60
```
