# Two Witnesses

Welcome to Two Witnesses on Exercism's Lean Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

`Bool` is the type of truth values.
It has two values, `true` and `false`.

```lean
#eval true  -- true
```

## Combining Bool values

`&&` is "and". 
It is `true` only when both sides are `true`.

```lean
#eval true && false -- false
#eval true && true  -- true
```

`||` is "or". 
It is `true` when at least one side is `true`.

```lean
#eval true || false -- true
#eval false || false -- false
```

`!` is "not". 
It flips a `Bool`, so that `true` becomes `false` and `false` becomes `true`.

```lean
#eval !true  -- false
#eval !false -- true
```

`^^` is "xor" (exclusive or). 
It is `true` when exactly one side is `true`.
If both sides are `false` or both are `true`, it is `false`.

```lean
#eval true ^^ false -- true
#eval true ^^ true  -- false
```

## Short-circuit evaluation

`&&` does not look at its right side when the left side is `false`.
`||` does not look at its right side when the left side is `true`.
This is called short-circuit evaluation.

For example, `false && (some slow check)` skips the slow check entirely.
The result is already known to be `false` from the left side alone.

`^^` cannot short-circuit because its result always depends on both sides.

## Comparing Bool values

`Bool` supports `==` and `!=`, like `Nat` and `Int` do.

```lean
#eval true == true  -- true
#eval true == false -- false
#eval true != false -- true
```

## Instructions

Two people were at the harbor gate of Saltmere on the night Ilva left: the lamplighter and the fishmonger.
You question them both, and write down every answer as true or false.
Now you have to decide what their accounts are worth.

## 1. Check that a witness is credible

Define `isCredible`, a function with two `Bool` parameters, `wasAtGate` and `sawClearly`.
The function returns `true` only when both are `true`.

```lean
#eval isCredible true true  -- true
#eval isCredible true false -- false
```

## 2. Check that a witness is worth a second visit

A witness who knew Ilva, or who lives near the workshop, may remember more later.

Define `worthAsking`, a function with two `Bool` parameters, `knewIlva` and `livesNearby`.
The function returns `true` when at least one of them is `true`.

```lean
#eval worthAsking true false  -- true
#eval worthAsking false false -- false
```

## 3. Check whether Ilva left alone

Each witness tells you whether Ilva had company.

Define `leftAlone`, a function with one `Bool` parameter, `hadCompany`.
It returns the opposite of `hadCompany`.

```lean
#eval leftAlone true  -- false
#eval leftAlone false -- true
```

## 4. Check that two accounts agree

You ask both witnesses the same question: was Ilva carrying her map case?
Each answer is `true` for "yes" and `false` for "no".

Define `accountsAgree`, a function with two `Bool` parameters, `firstAnswer` and `secondAnswer`.
It returns `true` when both witnesses gave the same answer.

```lean
#eval accountsAgree true true  -- true
#eval accountsAgree true false -- false
```

## 5. Check that only one witness saw her

The gate lamp went out as Ilva passed, so at most one of the two can have seen her face.
If both say they did, or neither does, you have learned nothing.

Define `onlyOneSawHer`, a function with two `Bool` parameters, `lamplighterSaw` and `fishmongerSaw`.
It returns `true` only when exactly one of them is `true`.

```lean
#eval onlyOneSawHer true false -- true
#eval onlyOneSawHer true true  -- false
```

## Source

### Created by

- @oxe-i