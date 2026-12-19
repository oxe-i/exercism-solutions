# Gnarly Netball

Welcome to Gnarly Netball on Exercism's RISC-V Assembly Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

RISC-V has instructions to multiply and divide whole numbers.
They work on registers, just like `add` and `sub`.

## Multiplying

```asm
mul     a0, a1, a2      # a0 = a1 * a2
```

There is no `muli` instruction with an immediate.
To multiply by a fixed number, load it into a register first:

```asm
li      t0, 10          # t0 = 10
mul     a0, a0, t0      # a0 = a0 * 10
```

A register holds only 32 bits.
If the true answer is too big to fit, `mul` keeps the lowest 32 bits and throws the rest away.
The result **wraps around**, with no error, just as `add` does.

## Dividing

Division gives two answers: the **quotient** (how many times one number goes into the other) and the **remainder** (what is left over).
RISC-V has one instruction for each:

```asm
div     a0, a2, a3      # a0 = a2 / a3, the quotient
rem     a1, a2, a3      # a1 = the remainder of a2 / a3
```

For example, 17 divided by 5 is 3, with 2 left over:

```asm
li      t0, 17          # t0 = 17
li      t1, 5           # t1 = 5
div     t2, t0, t1      # t2 = 3
rem     t3, t0, t1      # t3 = 2
```

There is no `divi` or `remi` either, so a fixed divisor also goes in a register first.

### Negative numbers

`div` always gives a whole number.
It throws away any fraction, so the quotient moves **towards zero**.
This is called **truncating**.
`rem` gives a remainder with the same sign as the number being divided (the **dividend**).

Python's `//` and `%` are different.
`//` rounds **down**, towards minus infinity, and `%` gives a result with the same sign as the divisor.
For positive numbers they agree with `div` and `rem`, but for negative numbers they do not:

| Calculation     | RISC-V `div` / `rem` | Python `//` / `%` |
| --------------- | -------------------- | ----------------- |
| 7 divided by 2  | 3, remainder 1       | 3, remainder 1    |
| -7 divided by 2 | -3, remainder -1     | -4, remainder 1   |

In Python, `int(a / b)` truncates towards zero like `div` does:

```python
-7 // 2       # => -4  (rounds down)
int(-7 / 2)   # => -3  (truncates towards zero, like div)
```

With `div` and `rem`, this is always true:

```
dividend = quotient * divisor + remainder
```

### Dividing by zero

In Python, dividing by zero raises a `ZeroDivisionError`.
In RISC-V, the program does not stop and there is no error.
Instead:

- `div` by zero gives -1;
- `rem` by zero gives the dividend, unchanged.

### Unsigned division

`div` and `rem` treat their operands as **signed** numbers, which may be negative.
There are also `divu` and `remu`, which treat their operands as unsigned numbers, which are never negative.
A later concept covers unsigned numbers.

## Instructions

Your school is hosting this year's inter-school netball competition, and you have offered to help the organisers.
Twelve schools are taking part, from the town and from the villages along the coast.
One team, from a school near the surf beach, calls itself the Gnarly Waves.
(Surfers say "gnarly", with a silent g, for anything wild and exciting.)

The organisers would like some functions to help with the ladder and the other numbers.

## 1. Count the ladder points

Teams move up the ladder by earning points.
A win is worth 4 points, a draw is worth 2 points, and a loss is worth nothing.

Implement the `ladder_points` function, which takes the number of games a team has won and the number it has drawn, and returns the team's points.

```c
ladder_points(3, 1);
// => 14
```

## 2. Find the goals per quarter

A game of netball has four quarters.
The coaches want to know how many goals their team scores in an average quarter, as a whole number.

Implement the `goals_per_quarter` function, which takes the goals a team scored in a game and returns the goals per quarter, ignoring any fraction.

```c
goals_per_quarter(38);
// => 9
```

## 3. Find the average margin

A team's **margin** in a game is its goals minus the other team's goals.
A team that is losing more than it wins has a negative total margin.

Implement the `average_margin` function, which takes a team's total margin over several games and the number of games, and returns the average margin per game.
Ignore any fraction, so that the result moves towards zero: an average of -3.5 becomes -3.

```c
average_margin(-7, 2);
// => -3
```

## 4. Share the oranges

At half-time, the players share a box of oranges.
Every player gets the same number, and any that are left over go back in the box for the umpires.

Implement the `oranges_left` function, which takes the number of oranges and the number of players, and returns the number of oranges left over.
If there are no players, every orange is left over.

```c
oranges_left(30, 7);
// => 2
```

## 5. Book the buses

Each school travels to the competition by bus.
A bus can carry a fixed number of people, and nobody can be left behind, so a part-full bus still counts as a whole bus.

Implement the `buses_needed` function, which takes the number of people travelling and the number of seats on each bus, and returns the number of buses to book.
The number of seats is always at least 1.

```c
buses_needed(41, 20);
// => 3
```

## Source

### Created by

- @keiravillekode