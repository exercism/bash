# Instructions

It is quiz night at your local pub, and you are keeping score.
You are writing a set of functions in `quiz_night.sh`.

This script is not run directly.
Instead, it is loaded into another shell with `source`, and then its functions are called:

```bash
source ./quiz_night.sh
total_points 3 5 2             # => 10
```

Each function must change only the variables that its task says it changes.

This exercise needs bash 4.3 or later.
The bash that comes with macOS is older.

## 1. Total the points

The `total_points` function takes any number of scores as arguments, and prints their total.
With no arguments, it prints `0`.

It must not create or change any variables outside the function.

```bash
total=99
total_points 3 5 2             # => 10
echo "$total"                  # => 99
```

## 2. Read a score card

A score card is a player's name and score, separated by a colon, such as `Ada Lovelace:42`.

The `split_card` function takes a score card as its argument.
It assigns the name to the variable `name` and the score to the variable `score`.
The function that calls `split_card` declares those two variables.

```bash
show() {
    local name score
    split_card "Ada Lovelace:42"
    echo "$name has $score"
}
show                           # => Ada Lovelace has 42
```

## 3. Cheer for a team

The `cheer` function takes no arguments.
It prints `Go, <team>!`, using the value of the variable `team`.

The `cheer_for` function takes the name of a team, and uses `cheer` to cheer for that team.
It must not change the value of `team` outside the function.

```bash
team=Owls
cheer_for Hawks                # => Go, Hawks!
cheer                          # => Go, Owls!
```

## 4. Crown the winner

The `crown` function takes the name of the winner.
It assigns it to the _global_ variable `winner`, even if the caller has a local variable with the same name.

```bash
final() {
    local winner=nobody
    crown "Grace"
    echo "inside: $winner"
}
final                          # => inside: nobody
echo "outside: $winner"        # => outside: Grace
```

## 5. Fix the number of rounds

The `set_rounds` function takes a number.
It assigns it to the global variable `rounds`, which must not be changed afterwards.
This must work even if the caller has a local variable named `rounds`.

```bash
set_rounds 5
echo "$rounds"                 # => 5
rounds=10
# => bash: rounds: readonly variable
```

## 6. Have a practice round

The `practice` function takes a command and its arguments.
It runs the command, so that any changes the command makes to variables are forgotten afterwards.

```bash
team=Owls
rename() {
    team=Hawks
    cheer
}
practice rename                # => Go, Hawks!
echo "$team"                   # => Owls
```
