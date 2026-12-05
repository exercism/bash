# Instructions

You work at a car factory, and you want a script to help you analyze the production of its assembly line.

The speed of the line can be set from `0` (off) to `10` (maximum).
For each step of speed, the line produces 221 cars per hour, so at speed `4` it produces `4 * 221 = 884` cars per hour.

A faster line also spoils more cars.
The _success rate_ is the percentage of cars that have no faults:

| Speed  | Success rate |
| ------ | ------------ |
| 0 to 4 | 100%         |
| 5 to 8 | 90%          |
| 9      | 80%          |
| 10     | 77%          |

You have six tasks, and they all belong to the same script.
The first argument names the task to perform, and the remaining arguments are the data for that task.
The script you are given already runs the right part of the code for each task, so you only need to fill in each part.

All the numbers are whole numbers.
When a result has a fractional part, round it down.
Do not print anything other than the requested output.

## 1. Find the success rate

The argument is the speed of the line.
Print the success rate as a percentage, without the `%` sign.

```text
$ bash cars_assemble.sh success-rate 7
90
```

## 2. Calculate the production per hour

The argument is the speed of the line.
Print the number of cars produced in one hour, including the faulty ones.

```text
$ bash cars_assemble.sh production 4
884
```

## 3. Calculate the working cars per hour

The first argument is the speed of the line, and the second is the success rate as a percentage.
Use the rate you are given; you don't need to work it out from the speed.
Print the number of cars without faults produced in one hour.

At speed 5 the line produces 1105 cars per hour.
With a success rate of 90, that is 994.5 working cars, which rounds down to 994.

```text
$ bash cars_assemble.sh working 5 90
994
```

## 4. Calculate the working cars per minute

The arguments are the same as in the previous task.
Print the number of cars without faults produced in one minute.

```text
$ bash cars_assemble.sh per-minute 5 90
16
```

## 5. Load the cars for shipping

The finished cars are shipped by train.
The first argument is the number of cars, and the second is the number of cars that fit on one train.

Print the number of full trains, and the number of cars left over, separated by a space.

```text
$ bash cars_assemble.sh shipping 994 150
6 94
```

## 6. Expand the factory

The factory is growing.
Each expansion doubles the number of assembly lines: there is 1 line before any expansion, 2 lines after one expansion, 4 lines after two, and so on.
All the lines run at the same speed.

The first argument is the speed of the lines, and the second is the number of expansions.
Print the number of cars produced in one hour by the whole factory, including the faulty ones.

At speed 4 each line produces 884 cars per hour.
After 3 expansions there are 8 assembly lines, so the factory produces 7072 cars.

```text
$ bash cars_assemble.sh expanded 4 3
7072
```
