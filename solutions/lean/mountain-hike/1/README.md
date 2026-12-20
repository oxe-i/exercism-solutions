# Mountain Hike

Welcome to Mountain Hike on Exercism's Lean Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

Lean has two common types for whole numbers.
`Nat` is for numbers that are never negative.
`Int` is for numbers that can be negative.

## `Nat`

A plain number like `12` is a `Nat` by default.
A `Nat` has no fixed upper limit.

`Nat` supports the usual arithmetic operators.

```lean
#eval 3 + 4 -- 7
#eval 3 * 4 -- 12
#eval 7 / 2 -- 3
#eval 7 % 2 -- 1
```

`/` rounds down.
`%` gives the remainder (modulus).

### Subtraction on `Nat`

A `Nat` can never be negative.
So subtraction on `Nat` stops at `0`.

```lean
#eval 8 - 2  -- 6
#eval 8 - 20 -- 0
```

If a result would be less than `0`, Lean gives `0` instead.
This is called truncated subtraction.

## `Int`

Use `Int` when you need negative numbers.

```lean
def temperature : Int := -5
#eval temperature -- -5
```

Subtraction on `Int` does not stop at `0`.

```lean
#eval (3 : Int) - 5 -- -2
```

A negative literal needs parentheses when it is a function argument.

```lean
def addTemperatures (a b : Int) : Int :=
  a + b

#eval addTemperatures 3 (-5) -- -2
```

Without the parentheses, Lean reads `-5` as subtraction, not as a negative number.

`Int.natAbs` gives the absolute value of an `Int`: its distance from `0`, as a `Nat`.

```lean
#eval Int.natAbs (-5) -- 5
#eval Int.natAbs 3    -- 3
```

### Division and Modulus on `Int`

Division on two positive `Int` behaves exactly like on `Nat`.

However, when one of the numbers is negative, Lean follows the mathematical convention of always having a non-negative remainder.
This remainder is chosen so that `divisor * quotient + remainder == dividend`.

That means that the result may change whether the negative number is the dividend (the number being divided) or the divisor (the number dividing the dividend):

```lean
-- negative dividend
#eval (-7 : Int) / 3 -- -3
#eval (-7 : Int) % 3 --  2

-- negative divisor
#eval 7 / (-3 : Int) -- -2
#eval 7 % (-3 : Int) --  1
```

Note that in real, mathematical, division, `-7 / 3 == 7 / -3 == -2.333...`.
In `Int` division, as a rule of thumb:

- when the divisor is positive, we take the floor (`-2.333...` becomes `-3`).
- when the divisor is negative, we take the ceiling (`-2.333...` becomes `-2`).

## Comparing numbers

You can compare numbers with `< <= > >= == !=`.

```lean
#eval 3 < 5  -- true
#eval 3 == 3 -- true
```

These comparisons return a `Bool`.
You will learn about `Bool` later.

## Instructions

Most of Ilva's journal is in cipher, but one page is not: a sketch of the hill road behind Saltmere, with times and heights noted along it.
It is the only lead you have, so you fill a canteen and walk the same road, keeping a log to check against hers.

## 1. Convert hours and minutes to total minutes

Ilva wrote down how long each stretch of the road took her, in hours and minutes.

Define `totalMinutes`, a function with two `Nat` parameters, hours and minutes.
It returns the total number of minutes.

```lean
#eval totalMinutes 2 30 -- 150
#eval totalMinutes 0 45 -- 45
```

## 2. Split total minutes back into hours and minutes

Your own log counts minutes only.

Define `fullHours`, a function that takes a total number of minutes.
It returns how many full hours that is.

Define `remainingMinutes`, a function that takes a total number of minutes.
It returns the minutes left over after the full hours.

```lean
#eval fullHours 150        -- 2
#eval remainingMinutes 150 -- 30
#eval fullHours 45         -- 0
#eval remainingMinutes 45  -- 45
```

## 3. Calculate the water left in the canteen

There is no spring on the hill road.

Define `waterLeft`, a function with two `Nat` parameters, the canteen's capacity and the water already used, both in milliliters.
It returns how much water is left.

A canteen can never hold less than `0` water.

```lean
#eval waterLeft 2000 500  -- 1500
#eval waterLeft 2000 5000 -- 0
```

## 4. Calculate the elevation change

Ilva noted the altitude at every bend of the road.

Define `elevationChange`, a function with two `Int` parameters, the starting and the final altitude, in meters.
It returns the difference between them.
The result is negative when the road went downhill.

```lean
#eval elevationChange 1200 1450 -- 250
#eval elevationChange 1200 950  -- -250
```

## Source

### Created by

- @oxe-i