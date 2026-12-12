# Numerical Methods in MATLAB

A collection of MATLAB implementations of classical numerical methods, written for teaching and research in numerical analysis and numerical linear algebra.

**Author:** Suneel Kumar, PhD Scholar, Thapar Institute of Engineering and Technology

## Contents

| Method | Folder | Description |
| :--- | :--- | :--- |
| Gaussian elimination | [`gaussian-elimination`](gaussian-elimination) | Solves `A*x = b` using forward elimination with partial pivoting and back substitution |

More methods will be added over time.

## Gaussian Elimination

### Method

To solve the linear system **Ax = b**, the method has two stages:

1. **Forward elimination.** The matrix is reduced to upper triangular form. At each step, *partial pivoting* swaps rows so that the largest available pivot (in absolute value) is used. This avoids division by zero and limits the growth of round-off error.
2. **Back substitution.** The unknowns are found from the last equation upward.

The method requires about (2/3)n³ floating-point operations for an n × n system.

### Usage

```matlab
A = [2 1 -3; -3 -1 2; -2 1 2];
b = [8; -11; -3];
x = gauss_elimination(A, b)
```

Output:

```
x =
    2.8889
    2.5556
    0.1111
```

The exact solution is x = (26/9, 23/9, 1/9).

Run `example_gauss.m` to solve this example and compare the result with MATLAB's built-in `A\b`.

## Requirements

MATLAB R2016b or later. The code also runs in GNU Octave.

## Running the code

```matlab
cd gaussian-elimination
example_gauss
```
