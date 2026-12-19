# Quay Crates

Welcome to Quay Crates on Exercism's RISC-V Assembly Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

Assembly language is the language a processor understands, written as text.
Each line is one small step for the processor to carry out: add these two
numbers, copy that number over here, return to whoever called us.

## Registers

In Python or JavaScript you can make as many variables as you like.
A RISC-V processor instead has 32 **registers**: storage spaces built into the processor, each holding one 32-bit whole number.
Every calculation happens in registers.

The registers you will use first are:

| Register      | Used for                                                  |
| ------------- | --------------------------------------------------------- |
| `a0` to `a7`  | the arguments a function receives, and the value it returns |
| `t0` to `t6`  | temporary values, for working things out along the way      |
| `zero`        | always holds 0, and ignores anything written to it          |

## Instructions

An instruction is written as its name, then its operands, separated by commas.
The first operand is usually the register that receives the result.

```asm
li      t0, 120         # t0 = 120     (load immediate)
mv      t1, a0          # t1 = a0      (copy a register)
add     a0, a1, a2      # a0 = a1 + a2
sub     a0, a1, a2      # a0 = a1 - a2
addi    a0, a0, 5       # a0 = a0 + 5
addi    a0, a0, -5      # a0 = a0 - 5
```

A number written directly into an instruction, like the `5` above, is called an **immediate**.
There is no `subi` instruction, because `addi` with a negative immediate does the same job.

Everything after a `#` on a line is a comment, which the assembler ignores.

## Functions

Here is a complete function, with a Python version for comparison:

```asm
.text
.global add_three

# Returns the sum of its three arguments.
add_three:
        add     a0, a0, a1
        add     a0, a0, a2
        ret
```

```python
def add_three(a, b, c):
    return a + b + c
```

- `.text` tells the assembler that what follows is code.
- `.global add_three` makes the function visible to other files, so the tests can call it.
- `add_three:` is a **label**. It names the place where the function's code starts.
- The function's first argument arrives in `a0`, the second in `a1`, the third in `a2`, and so on.
- Whatever is in `a0` when the function reaches `ret` is its return value.
- `ret` returns to the code that called the function.

Lines starting with `.` are **directives**: instructions for the assembler itself, rather than for the processor.

## Instructions

You have a holiday job on the quay at Nukuʻalofa, helping load the inter-island cargo ship _Moana Star_.
Crates of taro, tinned fish and school books are swung aboard by crane, and the tally clerk keeps track of them all with a notebook and a pencil.

The clerk would like a few small functions to check the sums.

## 1. Know the size of the hold

The _Moana Star_'s cargo hold has room for exactly 120 crates.

Implement the `hold_capacity` function, which returns the number of crates the hold can carry.

```c
hold_capacity();
// => 120
```

## 2. Order some spares

The voyage between the islands can be rough, and a crate is sometimes damaged on the way, so every order includes 3 spare crates.

Implement the `crates_with_spares` function, which takes the number of crates a shop has ordered and returns the number to send, including the spares.

```c
crates_with_spares(10);
// => 13
```

## 3. Work out the space left

Implement the `space_left` function, which takes the number of crates already loaded and returns how many more will fit in the hold.

```c
space_left(45);
// => 75
```

## 4. Keep a running count

At each island the ship calls at, some crates are unloaded and others are loaded.

Implement the `crates_on_board` function, which takes three arguments: the number of crates on board when the ship arrives, the number unloaded, and the number loaded.
It returns the number of crates on board when the ship leaves.

```c
crates_on_board(80, 30, 25);
// => 75
```

## 5. Trust the crane

The clerk writes a count in the notebook, and the crane has its own counter.
When the two disagree, the clerk uses the crane's count, because it is checked against the ship's manifest.

Implement the `checked_count` function, which takes the clerk's count and the crane's count, and returns the crane's count.

```c
checked_count(41, 42);
// => 42
```

## Source

### Created by

- @keiravillekode